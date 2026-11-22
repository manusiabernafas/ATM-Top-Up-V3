<?php
session_start();
$guest = true;
$date = date('Y-m-d H:i:s');
require_once '../../mainconfig.php';
if(!isset($db)) die("#Lynch Store");
$username = $_SESSION['user']['username'];
$userss = $db->query("SELECT * FROM users WHERE username='$username'")->fetch_assoc();
$search1 = $db->query("SELECT * FROM deposit WHERE username = '$username' AND status = 'Pending'");
if($search1->num_rows == 1) header('location: '.base_url('/account/deposit/check?invoice='.$search1->fetch_assoc()['order_id']));

if(isset($_POST['confirm'])) {
    $metode = $_POST['method'];
    $jumlah = $_POST['jumlah'];
    $harga_real = $jumlah;
    $min_depo = '10000';
    $max_depo = '2000000';
    $rate = $jumlah * 0;
    $rate_x = $jumlah - $rate;
    $opo = 0;
    if($username == "") {
        $_SESSION['alert'] = ['danger','Failed','Silahkan Login Terlebih dahulu'];
    } else if(!$metode || !$jumlah) {
        $_SESSION['alert'] = ['danger','Failed!','There is still a blank form.'];
    } else if($jumlah < $min_depo) {
        $_SESSION['alert'] = ['danger','Failed!','The minimum deposit is Rp. '.number_format($min_depo).'.'];
    } else if($jumlah > $max_depo) {
        $_SESSION['alert'] = ['danger','Failed!','The maximum deposit is Rp. '.number_format($max_depo).'.'];
    } else if($db->query("SELECT id FROM deposit WHERE username = '$username' AND status = 'Pending'")->num_rows >= 1) {
        $_SESSION['alert'] = ['danger','Failed!','Harap Selesaikan Transaksi Sebelumnya'];
    } else {
        $provider = $db->query("SELECT * FROM metode_guest WHERE id='$metode'");
        if($provider->num_rows !== 0){
            $order_id = 'LS'.rand(000000,999999);
            $provider_metode = $provider->fetch_assoc();
            $next = false;
            if($provider_metode['sistem'] == "Mutasi"){
                if($fetch_metode['metode'] == 'OVO'){
                    $opo = rand(0);
                    $harga_real = $jumlah + $opo;
                    $pay_url = $provider_metode['rek'];
                    $next = true;
                }else if($fetch_metode['metode'] == 'GOPAY'){
                    $opo = rand(0);
                    $harga_real = $jumlah + $opo;
                    $pay_url = $provider_metode['rek'];
                    $next = true;
                }else if($fetch_metode['metode'] == 'DANA'){
                    $opo = rand(0);
                    $harga_real = $jumlah + $opo;
                    $pay_url = $provider_metode['rek'];
                    $next = true;
                }else if($fetch_metode['metode'] == 'SHOPEEPAY'){
                    $opo = rand(0);
                    $harga_real = $jumlah + $opo;
                    $pay_url = $provider_metode['rek'];
                    $next = true;
                }else{
                    $opo = rand(0);
                    $harga_real = $jumlah + $opo;
                    $pay_url = $provider_metode['rek'];
                    $next = true;
                }
        }
        if ($next === true) {
            if (isset($pay_url)) {
                $rek = $pay_url;
            } else {
                $rek = !empty($provider_metode['rek']) ? $provider_metode['rek'] : '-';
            }
            $db->query("INSERT INTO deposit VALUES ('','$username','$order_id','".$provider_metode['metode']."','$rek','$harga_real','$rate_x','Pending','$date','$date')");
            $wapi = $db->query("SELECT * FROM options WHERE opt_name='tp-key'")->fetch_assoc();
                $wap = $db->query("SELECT * FROM options WHERE opt_name='tp-phone'")->fetch_assoc();
                        
                $data = [
                            'api_key' => $wapi['opt_value'],
                            'sender'  => $wap['opt_value'],
                            'number'  => $userss['phone'],
                            'message' => '*Rincian Deposit*
                            
- Username  : *'.$username.'*
- Nominal   : *'.$harga_real.'*
- Metode    : *'.$provider_metode['metode'].'*
- Rekening  : *'.$rek.'*
- Status    : *Pending*
- Tanggal   : *'.$date.'*

*Silahkan Lakukan Transfer Sesuai Nominal, Diatas.*

*Bantuan*
*Cs 1 : 083809200616*

*BY '.config('web','title').'*'];
                            $curl = curl_init();
                            curl_setopt_array($curl, array(
                               CURLOPT_URL => 'https://wabot.myrigaming.my.id/send-message',
                                    CURLOPT_RETURNTRANSFER => true,
                                    CURLOPT_ENCODING => '',
                                    CURLOPT_MAXREDIRS => 10,
                                    CURLOPT_TIMEOUT => 0,
                                    CURLOPT_FOLLOWLOCATION => true,
                                    CURLOPT_HTTP_VERSION => CURL_HTTP_VERSION_1_1,
                                    CURLOPT_CUSTOMREQUEST => 'POST',
                                    CURLOPT_POSTFIELDS => json_encode($data),
                                    CURLOPT_IPRESOLVE => CURL_IPRESOLVE_V4,
                                    CURLOPT_HTTPHEADER => array(
                                        'Content-Type: application/json'),
                                ));
                            $res_wa = curl_exec($curl);
            if (isset($pay_url)) {
                $_SESSION['alert'] = ['success', 'Success!', 'Pembelian Berhasil'];
                header('location:/account/deposit/check?invoice=' . $order_id);
            } else {
                $_SESSION['alert'] = ['success', 'Success!', 'Berikut detail pesanan kamu.'];
                header('location:/account/deposit/check?invoice=' . $order_id);
            }
        }
    } else {
        $_SESSION['alert'] = ['danger','Failed!','System Busy, please try again later.'];
        }
    }
}
require '../../layouts/header.php';
?>
<div class="row justify-content-center">
    <div class="col-12 col-md-6">
        <div class="card">
            <div class="card-body">
                <h4 class="header-title"><i class="far fa-credit-card"></i> Deposit Saldo</h4>
                
                <form id="form-order" class="form-horizontal" method="POST">
					<div class="form-group">
						<label class="placeholder">Metode</label>
						<select name="method" id="method" class="form-control" required>
						    <option selected disabled> - Pilih Metode Pembayaran -</option>
						    <?php $prov = $db->query("SELECT * FROM metode_guest ORDER BY id ASC");
						    while($fetch_metode = $prov->fetch_assoc()):?>
						    <?php if($fetch_metode['metode'] !== "Saldo Akun" && $fetch_metode['sistem'] !== 'Tripay'):?>
						    <option value="<?= $fetch_metode['id']; ?>"><?= $fetch_metode['metode'];?> (<?=$fetch_metode['sub_ket'];?>)</option>
						    <?php endif;?>
						    <?php endwhile; ?>
						</select>
					</div>
					<div class="form-group">
                        <div class="row">
                            <div class="col-12">
                                <label class="placeholder">Nominal</label>
                                <input type="number" name="jumlah" id="jumlah" placeholder="50000" class="form-control" required>
                            </div>
						</div>
					</div>
					<div class="form-group">
                        <div class="row">
                            <div class="col-6 mb-2">
                                <label class="placeholder">Rate</label>
                                <input type="text" name="rate" id="rate" placeholder="" class="form-control" disabled>
                            </div>
                            <div class="col-6 mb-2">
                                <label class="placeholder">Saldo Didapat</label>
                                <input type="number" name="get_saldo" id="get_saldo" placeholder="" class="form-control" disabled>
                            </div>
						</div>
					</div>
					<div class="form-group text-right">
                        <button type="submit" name="confirm" class="btn btn-primary waves-effect waves-light"><i class="fas fa-credit-card"></i> Deposit</button>
                    </div>
				</form>
			</div>
		</div>
    </div>
    <div class="col-12 col-md-6">
        <div class="card">
            <div class="card-body">
                <h4 class="header-title">Informasi Deposit</h4>
                
                <b>Langkah-langkah deposit:</b>
                <ul>
                    <li>Pilih metode pembayaran yang Anda inginkan.</li>
                    <li>Masukkan jumlah deposit.</li>
                    <li>Klik Deposit</li>
                    <li>Transfer Sesuai Nominal yang ditentukan</li>
                    <li>Setelah Transfer Mohon Konfirmasi Ke <a href="https://wa.me/6283809200616"> <span>WhatsApp Admin</span></li>
                </ul>
            </div>
        </div>
    </div>
</div>
<?php include_once '../../layouts/footer.php'; ?>
<script>
        $(document).ready(function(){
        $("#jumlah").on("input", function(){
            var rate = $(this).val() *0 ;
            var get_sal = $(this).val() - rate;
            $("#get_saldo").val(parseInt(get_sal));
            $("#rate").val(parseInt(rate));
        });
});
</script>