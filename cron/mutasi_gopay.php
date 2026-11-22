<?php
require("../mainconfig.php");
require("../lib/gopay/gopay.php");


$dt = $db->query("SELECT * FROM akun_mutasi WHERE type = 'GOPAY'")->fetch_assoc();
$Gopay = new GojekPay($dt['token']);
$mut = json_decode($Gopay->getTransactionHistory(), true);

for($indeks = 0; $indeks <= count($mut['data']['success'])-1; $indeks++) {
    $data       = $mut['data']['success'][$indeks];
    $type       = $data['type'];
    $saldo      = $data['amount']['value'];
    $deskripsi  = $data['description'];
    $waktu      = $data['transacted_at'];
    $ref_trx    = $data['transaction_ref'];
    
     $dataGopay = $db->query("SELECT * FROM mutasi WHERE code='GOPAY' AND amount = '$saldo'");
     if($dataGopay->num_rows > 0) {
        echo "<br>Data Mutasi GOPAY Sudah Ada Di Database<br>";
     } else {
    
    $i = $db->query("INSERT INTO mutasi VALUES ('', '-', '$saldo','$deskripsi', '$waktu', 'Unread','GOPAY')");
    if($i == TRUE) {
        $data_deposit = $db->query("SELECT * FROM deposit WHERE metode='GOPAY' AND amount='$saldo'");
        $data_order = $db->query("SELECT * FROM pembelian_guest WHERE harga='$saldo'");
        if($data_order->num_rows !== 0){
        $db->query("UPDATE pembelian_guest SET status='Processing',sn='Transaksi Pending' WHERE metode='GOPAY' AND harga='$saldo'");
        }else if($data_deposit->num_rows !== 0){
            $db->query("UPDATE deposit SET status='Success' WHERE metode='GOPAY' AND amount='$saldo'");
            $data_depo = $data_deposit->fetch_assoc();
            $user = $data_depo['username'];
            $db->query("UPDATE users SET saldo='saldo+$saldo WHERE username='$user'");
        }
        echo '<b><font color="green">SUKSES! -></font> DATA MUTASI GOPAY TELAH DITAMBAHKAN KE DATABASE</b><br>';
    } else {
        echo '<b><font color="red">GAGAL! -></font> GAGAL MENAMPILKAN DATA MUTASI GOPAY</b><br>';
        }
    }
}
?>