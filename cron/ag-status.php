<?php
require '../mainconfig.php';
$query = mysqli_query($db, "SELECT * FROM pembelian_guest WHERE  provider='AG' AND sn='Transaksi Pending'AND  status IN ('Success', ' ', '') ORDER BY id DESC");


$g = date('Y-m-d H:i:s');

while($fetch = mysqli_fetch_assoc($query)) {
    $AG = $db->query("select * from provider where code='AG'")->fetch_assoc();
    $merchant_id = $AG['merchant_id'];
    $secret = $AG['api_key'];
$curl = curl_init();

curl_setopt_array($curl, array(
  CURLOPT_URL => 'https://v1.apigames.id/merchant/'.$merchant_id.'/cektrx/'.$fetch['order_id'],
  CURLOPT_RETURNTRANSFER => true,
  CURLOPT_ENCODING => '',
  CURLOPT_MAXREDIRS => 10,
  CURLOPT_TIMEOUT => 0,
  CURLOPT_FOLLOWLOCATION => true,
  CURLOPT_HTTP_VERSION => CURL_HTTP_VERSION_1_1,
  CURLOPT_CUSTOMREQUEST => 'GET',
  CURLOPT_IPRESOLVE => CURL_IPRESOLVE_V4,
));

$result = curl_exec($curl);
    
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
            mysqli_query($db, "UPDATE pembelian_guest SET date_update='$g', status = '$status', sn = '$note' WHERE id = '".$fetch['id']."'");
            $wapi = $db->query("SELECT * FROM options WHERE opt_name='tp-key'")->fetch_assoc();
            $wap = $db->query("SELECT * FROM options WHERE opt_name='tp-phone'")->fetch_assoc();
            if(!$fetch['additional_target']){
                $targets = $fetch['target'];
            }else{
               $targets = $fetch['target'].'('.$fetch['additional_target'].')';
            }         
            $WhatsApp->sendMessage('https://wabot.myrigaming.my.id/',$wapi['opt_value'],$wap['opt_value'],$fetch['phone'],"*Transaksi ".$statuss."\n*- ID User : *".$targets."\n*- Produk  : *".$fetch['layanan']."\n*- SN      : ".$note."\nTerima Kasih, Ditunggu Orderan Selanjutnya*\n\n*BY ".config('web','title')."*");
            
        }
    } else {
        $req_message = 'Gagal melakukan koneksi server.';
    }
}