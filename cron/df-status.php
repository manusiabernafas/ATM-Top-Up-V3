<?php
require '../mainconfig.php';
$query = mysqli_query($db, "SELECT * FROM pembelian_guest WHERE  provider='DF' AND sn='Transaksi Pending'AND  status IN ('Success', ' ', '') ORDER BY id DESC");
$g = date('Y-m-d H:i:s');

while($fetch = mysqli_fetch_assoc($query)) {
    $harga = $fetch['harga'];
    $DFs = $db->query("select * from provider where code='DF'");
    $DF = $DFs->fetch_assoc();
    
    if($fetch['games'] == 'Genshin Impact'){
    $post_data = json_encode([
        'username' => $DF['api_id'],
        'buyer_sku_code' => $fetch['sku'],
        'customer_no' => $fetch['additional_target'].$fetch['target'],
        'ref_id' => $fetch['order_id'],
        'sign' => md5($DF['api_id'].$DF['api_key'].$fetch['order_id']),
        ]);
    }else{
    $post_data = json_encode([
        'username' => $DF['api_id'],
        'buyer_sku_code' => $fetch['sku'],
        'customer_no' => $fetch['target'].$fetch['additional_target'],
        'ref_id' => $fetch['order_id'],
        'sign' => md5($DF['api_id'].$DF['api_key'].$fetch['order_id']),
    ]);
    }
    $result = $curl->connectPost($DF['link'].'transaction',$post_data);
    
    if (isset($result['data'])) {
        
        $status = $result['data']['status'];
        $note = $result['data']['sn'] !== '' ? $result['data']['sn'] : $result['data']['message'];
        
        if ($status === 'Gagal') {
            $status = 'Canceled';
             if($fetch['username'] !== "" || $fetch['username'] !== "none"){
               $db->query("UPDATE users SET saldo=saldo+{$fetch['harga']} WHERE username='{$fetch['username']}'");
               $db->query("INSERT INTO history_balance VALUES ('','{$fetch['username']}','{$fetch['harga']}','+','$g')");
             }
        } else if ($status === 'Sukses') {
            $status = 'Success';
        } else {
            $status = 'Pending';
        }
        
        if (in_array($status, ['Canceled', 'Success'])) {
            mysqli_query($db, "UPDATE pembelian_guest SET date_update='$g', status = '$status', sn = '$note' WHERE id='".$fetch['id']."'");
            $wapi = $db->query("SELECT * FROM options WHERE opt_name='tp-key'")->fetch_assoc();
            $wap = $db->query("SELECT * FROM options WHERE opt_name='tp-phone'")->fetch_assoc();
            if(!$fetch['additional_target']){
                $targets = $fetch['target'];
            }else{
               $targets = $fetch['target'].'('.$fetch['additional_target'].')';
            }         
            $WhatsApp->sendMessage('https://wabot.myrigaming.my.id/',$wapi['opt_value'],$wap['opt_value'],$fetch['phone'],"*Transaksi ".$statuss."*\n- ID User : *".$targets."*\n- Produk  : *".$fetch['layanan']."*\n- SN      : ".$note."\n*Terima Kasih, Ditunggu Orderan Selanjutnya*\n\n*BY ".config('web','title')."*");

        }
    } else {
        $req_message = 'Gagal melakukan koneksi server.';
    }
}