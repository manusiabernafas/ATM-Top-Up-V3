<?php
require_once("../mainconfig.php");
$date = date('Y-m-d H:i:s');
 
$cek = $db->query("SELECT * FROM pembelian_guest WHERE status='Processing' AND sn='Transaksi Pending'");
    
while($data_depo = $cek->fetch_assoc()){
    $db->query("UPDATE pembelian_guest SET date_update='$date' WHERE status='Processing' AND sn='Transaksi Pending' AND harga='{$data_depo['harga']}'");
    if ($data_depo['metode'] == 'GOPAY'){
        $db->query("UPDATE mutasi SET status='Read' WHERE code='GOPAY' AND amount='{$data_depo['harga']}");
    } else if ($data_depo['metode'] == 'OVO'){
        $db->query("UPDATE mutasi SET status='Read' WHERE code='OVO' AND amount='{$data_depo['harga']}");
    }else if ($data_depo['metode'] == 'DANA'){
        $db->query("UPDATE mutasi SET status='Read' WHERE code='DANA' AND amount='{$data_depo['harga']}");
    }else if ($data_depo['metode'] == 'SHOPEEPAY'){
        $db->query("UPDATE mutasi SET status='Read' WHERE code='SHOPEEPAY' AND amount='{$data_depo['harga']}");
    }else if ($data_depo['metode'] == 'BCA'){
        $db->query("UPDATE mutasi SET status='Read' WHERE code='BCA' AND amount='{$data_depo['harga']}");
    }
    if($data_depo->num_rows !== 0){
        $fetch_pesanan = $data_depo;
        $query_layanan = mysqli_query($db, "SELECT * FROM layanan_pulsa WHERE id = '".$fetch_pesanan['layanan_id']."'");
        if (mysqli_num_rows($query_layanan) !== 0) {
                    $fetch_layanan = mysqli_fetch_assoc($query_layanan);
                    if ($fetch_layanan['provider'] == 'DF') {
                        $DFS = mysqli_query($db, "SELECT * FROM provider WHERE code = 'DF'");
                        $DF = mysqli_fetch_array($DFS);
                        $reff = $fetch_pesanan['order_id'];
                        $df_user = $DF['api_id'];
                        $df_key = $DF['api_key'];
                        $result = $curl->connectPost($DF['link'].'transaction',['username' => $df_user,'buyer_sku_code' => $fetch_pesanan['sku'],'customer_no' => $fetch_pesanan['target'].$fetch_pesanan['additional_target'],'ref_id' => $reff,'sign' => md5($df_user.$df_key.$reff),]);
                        if (isset($result['data'])) {
                            if ($result['data']['status'] == 'Gagal') {
                                mysqli_query($db, "UPDATE pembelian_guest SET error_msg = '".$result['data']['message']."', status = 'Canceled' WHERE id = '".$fetch_pesanan['id']."'");
                                if($fetch_pesanan['username'] !== "" || $fetch_pesanan['username'] !== "none"){
                                        $db->query("UPDATE users SET saldo=saldo+{$fetch_pesanan['harga']} WHERE username='{$fetch_pesanan['username']}'");
                                        $db->query("INSERT INTO history_balance VALUES ('','{$fetch_pesanan['username']}','{$fetch_pesanan['harga']}','+','$date')");
                                    }
                            } else {
                                $sn = $result['data']['sn'] !== '' ? $result['data']['sn'] : $result['data']['message'];
                                mysqli_query($db, "UPDATE pembelian_guest SET status = 'Success', sn = 'Transaksi Pending' WHERE id = '".$fetch_pesanan['id']."'");
                                echo json_encode(['success' => true]);
                            }
                        } else {
                            mysqli_query($db, "UPDATE pembelian_guest SET error_msg = 'DigiFlazz tidak mereponse' WHERE id = '".$fetch_pesanan['id']."'");
                            if($fetch_pesanan['username'] !== "" || $fetch_pesanan['username'] !== "none"){
                                        $db->query("UPDATE users SET saldo=saldo+{$fetch_pesanan['harga']} WHERE username='{$fetch_pesanan['username']}'");
                                        $db->query("INSERT INTO history_balance VALUES ('','{$fetch_pesanan['username']}','{$fetch_pesanan['harga']}','+','$date')");
                                    }
                        }
                    } else if($fetch_layanan['provider'] == 'AG'){
                            $check_data = $db->query("SELECT * FROM provider WHERE code = 'AG'");
                            $AG = $check_data->fetch_assoc();
                            $resultS = $curl->connectPost($AG['link'].'transaksi',["ref_id" => $fetch_pesanan['order_id'], "merchant_id" => $AG['merchant_id'],"produk" => $fetch_pesanan['sku'],"tujuan" => $fetch_pesanan['target'].$fetch_pesanan['additional_target'],"signature" => md5($AG['api_key'].$AG['merchant_id'].$fetch_pesanan['order_id'].$fetch_pesanan['sku'].$fetch_pesanan['target'].$fetch_pesanan['additional_target'])]);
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
                    $result = $curl->connectPost($vip['link'],['key' => $vip['api_key'],'sign' => md5($vip['api_id'] . $vip['api_key']),'type' => 'order','service' => $fetch_pesanan['sku'],'data_no' => $fetch_pesanan['target'],'data_zone' => $fetch_pesanan['additional_target'] ?? null]);
                   if(isset($result)){
                            if($result['result'] == true){
                                $note = $result['data']['note'] !== '' ? $result['data']['note'] : $result['message'];
                                $status = $result['data']['status'];
                                $poi = $result['data']['trxid'];
                                if($status == 'success'){
                                    $statuss = 'Success';
                                    $db->query("UPDATE pembelian_guest SET status='Success', sn='Transaksi Pending', date_update='$date', provider_order_id='$poi' WHERE id='".$fetch_pesanan['id']."'");
                                }else if($status == 'error'){
                                    $statuss = 'Canceled';
                                    $db->query("UPDATE pembelian_guest SET status='Canceled', sn='$note', date_update='$date', provider_order_id='$poi' WHERE id='".$fetch_pesanan['id']."'");
                                    if($fetch_pesanan['username'] !== "" || $fetch_pesanan['username'] !== "none"){
                                        $db->query("UPDATE users SET saldo=saldo+{$fetch_pesanan['harga']} WHERE username='{$fetch_pesanan['username']}'");
                                        $db->query("INSERT INTO history_balance VALUES ('','{$fetch_pesanan['username']}','{$fetch_pesanan['harga']}','+','$date')");
                                    }
                                }else{
                                    $statuss = 'Success';
                                    $db->query("UPDATE pembelian_guest SET status='Success', sn='Transaksi Pending', date_update='$date', provider_order_id='$poi' WHERE id='".$fetch_pesanan['id']."'");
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