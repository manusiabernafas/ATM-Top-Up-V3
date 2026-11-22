<?php
require '../mainconfig.php';

$query = mysqli_query($db, "SELECT * FROM pembelian_guest WHERE  provider='VR' AND sn='Transaksi Pending' AND  status IN ('Success', ' ', '') ORDER BY id DESC");

$g = date('Y-m-d H:i:s');

while($fetch = mysqli_fetch_assoc($query)) {
    $VRS = $db->query("select * from provider where code='VR'");
    $VR = $VRS->fetch_assoc();
    $vr_id = $VR['api_id'];
    $vr_key = $VR['api_key'];
    $result = $curl->connectPost($VR['link'],['key' => $vr_key,'sign' => md5($vr_id.$vr_key),'type' => 'status','trxid' => 	$fetch['provider_order_id']]);
        if(isset($result)){
            if($result['result'] == true){
                $note = $result['data'][0]['note'] !== '' ? $result['data'][0]['note'] : $result['message'];
                $status = $result['data'][0]['status'];
                if($status == 'success'){
                    $statuss = 'Success';
                    $db->query("UPDATE pembelian_guest SET status='$statuss', sn='$note', date_update='$g' WHERE id='".$fetch['id']."' AND provider_order_id='".$fetch['provider_order_id']."'");
                }else if($status == 'error'){
                    $statuss = 'Canceled';
                    $saldo = $fetch['harga'];
                    $db->query("UPDATE pembelian_guest SET status='$statuss', sn='$note', date_update='$g' WHERE id='".$fetch['id']."' AND provider_order_id='".$fetch['provider_order_id']."'");
                    if($fetch['username'] !== "" || $fetch['username'] !== "none"){
                        $db->query("UPDATE users SET saldo=saldo+{$fetch['harga']} WHERE username='{$fetch['username']}'");
                        $db->query("INSERT INTO history_balance VALUES ('','{$fetch['username']}','{$fetch['harga']}','+','$g')");
                    }
                }else{
                    $statuss = 'Success';
                    $db->query("UPDATE pembelian_guest SET status='$statuss', sn='Transaksi Pending', date_update='$g' WHERE id='".$fetch['id']."' AND provider_order_id='".$fetch['provider_order_id']."'");
                }
            }else{
                $db->query("UPDATE pembelian_guest SET status='Canceled', sn='$note', date_update='$g' WHERE id='".$fetch['id']."' AND provider_order_id='".$fetch['provider_order_id']."'");
            }
            $wapi = $db->query("SELECT * FROM options WHERE opt_name='tp-key'")->fetch_assoc();
            $wap = $db->query("SELECT * FROM options WHERE opt_name='tp-phone'")->fetch_assoc();
            if(!$fetch['additional_target']){
                $targets = $fetch['target'];
            }else{
               $targets = $fetch['target'].'('.$fetch['additional_target'].')';
            }         
            $WhatsApp->sendMessage('https://wabot.myrigaming.my.id/',$wapi['opt_value'],$wap['opt_value'],$fetch['phone'],"*Transaksi ".$statuss."*\n- ID User : *".$targets."*\n- Produk  : *".$fetch['layanan']."*\n- SN      : ".$note."\n*Terima Kasih, Ditunggu Orderan Selanjutnya*\n\n*BY ".config('web','title')."*");
            
        }
}