<?php
require_once '../../mainconfig.php';

$data = json_decode(file_get_contents('php://input'), true);
if ($data) {
    if ($data['status'] == 'PAID') {
        
        $kode_deposit = $data['merchant_ref'];
        
        $query_deposit = mysqli_query($db, "SELECT * FROM deposit WHERE order_id = '$kode_deposit' AND status = 'Pending'");
        if (mysqli_num_rows($query_deposit) === 1) {
            $fetch_deposit = mysqli_fetch_assoc($query_deposit);
            
            $query_user = mysqli_query($db, "SELECT * FROM users WHERE username = '".$fetch_deposit['username']."'");
            
            if (mysqli_num_rows($query_user) === 1) {
                $fetch_user = mysqli_fetch_assoc($query_user);
                
                $get_saldo = $fetch_deposit['get_saldo'];
                $k_id = $fetch_deposit['order_id'];
                $tanggal = date('Y-m-d H:i:s');
                
                mysqli_query($db, "UPDATE deposit SET status = 'Success', date_update='$tanggal' WHERE username = '".$fetch_deposit['username']."' AND order_id='$kode_deposit'");
                mysqli_query($db, "UPDATE users SET saldo = saldo+$get_saldo WHERE username = '".$fetch_deposit['username']."'");
                error_log("[TRIPAY] DATA DEPOSIT WITH TRIPAY Rp. ".$fetch_deposit['amount']." Success");
                
            }else{
                error_log("[TRIPAY] DATA DEPOSIT WITH TRIPAY Rp. ".$fetch_deposit['amount']." Not Found");
                
            }
        } else {
            $query_pesanan = mysqli_query($db, "SELECT * FROM pembelian_guest WHERE order_id = '$kode_deposit' AND status = 'Pending'");
            
            if (mysqli_num_rows($query_pesanan) === 1) {
                
                $fetch_pesanan = mysqli_fetch_assoc($query_pesanan);
                
                $query_layanan = mysqli_query($db, "SELECT * FROM layanan_pulsa WHERE id = '".$fetch_pesanan['layanan_id']."'");
                
                if (mysqli_num_rows($query_layanan) === 1) {
                    
                    $fetch_layanan = mysqli_fetch_assoc($query_layanan);
                    
                    if ($fetch_layanan['provider'] == 'DF') {
                        $DFS = mysqli_query($db, "SELECT * FROM provider WHERE code = 'DF'");
                        $DF = mysqli_fetch_assoc($DFS);
                        $reff = $fetch_pesanan['order_id'];
                        
                        $df_user = $DF['api_id'];
                        $df_key = $DF['api_key'];
                        
                        $post_data = json_encode([
                            'username' => $df_user,
                            'buyer_sku_code' => $fetch_pesanan['sku'],
                            'customer_no' => $fetch_pesanan['target'].$fetch_pesanan['additional_target'],
                            'ref_id' => $reff,
                            'sign' => md5($df_user.$df_key.$reff),
                        ]);
                        
                        $ch = curl_init();
                        curl_setopt($ch, CURLOPT_URL, 'https://api.digiflazz.com/v1/transaction');
                        curl_setopt($ch, CURLOPT_RETURNTRANSFER, 1);
                        curl_setopt($ch, CURLOPT_FOLLOWLOCATION, 1);
                        curl_setopt($ch, CURLOPT_HTTPHEADER, ['Content-Type: application/json']);
                        curl_setopt($ch, CURLOPT_POST, 1);
                        curl_setopt($ch, CURLOPT_POSTFIELDS, $post_data);
                        $result = curl_exec($ch);
                        $result = json_decode($result, true);
                        
                        // $result = $curl->connectPost($DF['link'].'transaction',['username' => $df_user,'buyer_sku_code' => $fetch_pesanan['sku'],'customer_no' => $fetch_pesanan['target'].$fetch_pesanan['additional_target'],'ref_id' => $reff,'sign' => md5($df_user.$df_key.$reff)]);
                        
                        if (isset($result['data'])) {
                            
                            if ($result['data']['status'] == 'Gagal') {
                                mysqli_query($db, "UPDATE pembelian_guest SET error_msg = '".$result['data']['message']."', status = 'Canceled' WHERE id = '".$fetch_pesanan['id']."'");
                                if($fetch_pesanan['username'] !== "" || $fetch_pesanan['username'] !== "none"){
                                        $db->query("UPDATE users SET saldo=saldo+{$fetch_pesanan['harga']} WHERE username='{$fetch_pesanan['username']}'");
                                        $db->query("INSERT INTO history_balance VALUES ('','{$fetch_pesanan['username']}','{$fetch_pesanan['harga']}','+','$date'");
                                    }
                            } else {
                                
                                $sn = $result['data']['sn'] !== '' ? $result['data']['sn'] : $result['data']['message'];
                                
                                mysqli_query($db, "UPDATE pembelian_guest SET status = 'Success', sn = 'Transaksi Pending' WHERE id = '".$fetch_pesanan['id']."'");
                                
                                echo json_encode(['success' => true]);
                            }
                        } else {
                            mysqli_query($db, "UPDATE pembelian_guest SET error_msg = 'DigiFlazz tidak mereponse' WHERE id = '".$fetch_pesanan['id']."'");
                        }
                    } else if($fetch_layanan['provider'] == 'AG'){
                            $check_data = $db->query("SELECT * FROM provider WHERE code = 'AG'");
                            $AG = $check_data->fetch_assoc();
                            $resultS = $curl->connectPost($AG['link'].'transaksi',["ref_id" => $fetch_pesanan['order_id'],"merchant_id" => $AG['merchant_id'],"produk" => $fetch_pesanan['sku'],"tujuan" => $fetch_pesanan['target'].$fetch_pesanan['additional_target'],"signature" => md5($AG['api_key'].$AG['merchant_id'].$fetch_pesanan['order_id'].$fetch_pesanan['sku'].$fetch_pesanan['target'].$fetch_pesanan['additional_target'])]);
                            if (isset($resultS['data'])) {
                                
                                if ($resultS['data']['status'] === 'Gagal') {
                                    mysqli_query($db, "UPDATE pembelian_guest SET error_msg = '".$resultS['data']['message']."', status = 'Canceled' WHERE id = '".$fetch_pesanan['id']."'");
                                    if($fetch_pesanan['username'] !== "" || $fetch_pesanan['username'] !== "none"){
                                        $db->query("UPDATE users SET saldo=saldo+{$fetch_pesanan['harga']} WHERE username='{$fetch_pesanan['username']}'");
                                        $db->query("INSERT INTO history_balance VALUES ('','{$fetch_pesanan['username']}','{$fetch_pesanan['harga']}','+','$date')");
                                    }
                                } else if ($resultS['data']['status'] === 'Sukses') {
                                    $sn = $resultS['data']['sn'] !== '' ? $resultS['data']['sn'] : $resultS['data']['message'];
                                
                                    mysqli_query($db, "UPDATE pembelian_guest SET status = 'Success', sn = 'Transaksi Pending' WHERE id = '".$fetch_pesanan['id']."'");
                                
                                    echo json_encode(['success' => true]);
                                }
                            }else{
                                mysqli_query($db, "UPDATE pembelian_guest SET error_msg = 'ApiGames tidak mereponse' WHERE id = '".$fetch_pesanan['id']."'");
                                if($fetch_pesanan['username'] !== "" || $fetch_pesanan['username'] !== "none"){
                                        $db->query("UPDATE users SET saldo=saldo+{$fetch_pesanan['harga']} WHERE username='{$fetch_pesanan['username']}'");
                                        $db->query("INSERT INTO history_balance VALUES ('','{$fetch_pesanan['username']}','{$fetch_pesanan['harga']}','+','$date')");
                                    }
                            }
                    }else if($fetch_layanan['provider'] == 'VR'){
                        $check_data = $db->query("SELECT * FROM provider WHERE code = 'VR'");
                        $vip = $check_data->fetch_assoc();
                        $result = $curl->connectPost($vip['link'],['key' => $vip['api_key'],'sign' => md5($vip['api_id'] . $vip['api_key']),'type' => 'order','service' => $fetch_pesanan['sku'],'data_no' => $fetch_pesanan['target'],'data_zone' => $fetch_pesanan['additional_target']]);

                        if(isset($result)){
                            if($result['result'] == true){
                                $note = $result['data']['note'] !== '' ? $result['data']['note'] : $result['message'];
                                $status = $result['data']['status'];
                                if($status == 'success'){
                                    $poi = $result['data']['trxid'];
                                    $statuss = 'Success';
                                    $db->query("UPDATE pembelian_guest SET status='Success', sn='Transaksi Pending', date_update='$date', provider_order_id='$poi' WHERE id='".$fetch_pesanan['id']."'");
                                    $_SESSION['alert'] = ['success', 'Berhasil!', 'Pesanan berhasil di reorder.'];
                                }else if($status == 'error'){
                                    $statuss = 'Canceled';
                                    $db->query("UPDATE pembelian_guest SET status='Canceled', sn='$note', date_update='$date', provider_order_id='$poi' WHERE id='".$fetch_pesanan['id']."'");
                                    $_SESSION['alert'] = ['danger', 'Failed!', 'Pesanan Gagal di reorder. Respon: '.$result['message']];
                                    if($fetch_pesanan['username'] !== "" || $fetch_pesanan['username'] !== "none"){
                                        $db->query("UPDATE users SET saldo=saldo+{$fetch_pesanan['harga']} WHERE username='{$fetch_pesanan['username']}'");
                                        $db->query("INSERT INTO history_balance VALUES ('','{$fetch_pesanan['username']}','{$fetch_pesanan['harga']}','+','$date')");
                                    }
                                }else{
                                    $statuss = 'Success';
                                    $db->query("UPDATE pembelian_guest SET status='Success', sn='Transaksi Pending', date_update='$date', provider_order_id='$poi' WHERE id='".$fetch_pesanan['id']."'");
                                    $_SESSION['alert'] = ['success', 'Berhasil!', 'Pesanan berhasil di reorder.'];
                                }
                            }else{
                                $db->query("UPDATE pembelian_guest SET status='Canceled', sn='Tidak Terkoneksi Ke VR', date_update='$date', provider_order_id='$poi' WHERE id='".$fetch_pesanan['id']."'");
                                if($fetch_pesanan['username'] !== "" || $fetch_pesanan['username'] !== "none"){
                                        $db->query("UPDATE users SET saldo=saldo+{$fetch_pesanan['harga']} WHERE username='{$fetch_pesanan['username']}'");
                                        $db->query("INSERT INTO history_balance VALUES ('','{$fetch_pesanan['username']}','{$fetch_pesanan['harga']}','+','$date')");
                                    }
                            }
                        }
                    }else{
                        mysqli_query($db, "UPDATE pembelian_guest SET status = 'Processing', sn = 'Provider layanan : ".$fetch_layanan['provider']."' WHERE id = '".$fetch_pesanan['id']."'");
                        if($fetch_pesanan['username'] !== "" || $fetch_pesanan['username'] !== "none"){
                                        $db->query("UPDATE users SET saldo=saldo+{$fetch_pesanan['harga']} WHERE username='{$fetch_pesanan['username']}'");
                                        $db->query("INSERT INTO history_balance VALUES ('','{$fetch_pesanan['username']}','{$fetch_pesanan['harga']}','+','$date')");
                                    }
                    }
                } else {
                    mysqli_query($db, "UPDATE pembelian_guest SET error_msg = 'Layanan tidak ditemukan' WHERE id = '".$fetch_pesanan['id']."'");
                    if($fetch_pesanan['username'] !== "" || $fetch_pesanan['username'] !== "none"){
                                        $db->query("UPDATE users SET saldo=saldo+{$fetch_pesanan['harga']} WHERE username='{$fetch_pesanan['username']}'");
                                        $db->query("INSERT INTO history_balance VALUES ('','{$fetch_pesanan['username']}','{$fetch_pesanan['harga']}','+','$date')");
                                    }
                }
            } else {
                $query_pesanan = mysqli_query($db, "SELECT * FROM pembelian_guest WHERE order_id = '$merchantOrderId' AND status = 'Pending'");
            }
        }
    }
}