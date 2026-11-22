<?php
session_start();
$guest = true;
$date = date('Y-m-d H:i:s');
require_once '../../mainconfig.php';
$check = $db->query("SELECT * FROM reCapcha WHERE id='1'")->fetch_assoc();

if (!empty($_POST["g-recaptcha-response"])) {
    $generate_code = $_POST["g-recaptcha-response"];
    $secret = $check['secret'];

    $verify = file_get_contents(
        "https://www.google.com/recaptcha/api/siteverify?secret=" .
            $secret .
            "&response=" .
            $generate_code
    );
    $response = json_decode($verify);

    if ($response->success) {
        $message = "Berhasil diverifikasi";
    } else {
        $message = "Gagal diverifikasi";
    }
}

$query_games = mysqli_query($db, "SELECT * FROM games_guest WHERE slug = '$slug'");

if (mysqli_num_rows($query_games) == 0) {
    header('location: ../id');
    die;
}
$fetch_games = mysqli_fetch_assoc($query_games);

if (!empty($fetch_games['petunjuk'])) {
    if (filter_var($fetch_games['petunjuk'], FILTER_VALIDATE_URL)) {
        $petunjuk = $fetch_games['petunjuk'];
    } else {
        $petunjuk = false;
    }
} else {
    $petunjuk = false;
}

if (isset($_POST['target']) AND isset($_POST['produk']) AND isset($_POST['metode']) AND isset($_POST['wa'])) {
    
    $target = $_POST['target'];
    $additional_target = $_POST['server'];
    $produk = addslashes(trim(htmlspecialchars(mysqli_real_escape_string($db, $_POST['produk']))));
    $metode = addslashes(trim(htmlspecialchars(mysqli_real_escape_string($db, $_POST['metode']))));
    $wa = addslashes(trim(htmlspecialchars(mysqli_real_escape_string($db, $_POST['wa']))));
    $captcha = $_POST["g-recaptcha-response"];
    if (empty($target) OR empty($produk) OR empty($metode) OR empty($wa)) {
        $_SESSION['alert'] = ['danger', 'Failed!', 'Pembelian gagal dilakukan.'];
        
        
    } else {
        $query_produk = mysqli_query($db, "SELECT * FROM layanan_pulsa WHERE id = '$produk'");
        if (mysqli_num_rows($query_produk) === 1) {
            $fetch_produk = mysqli_fetch_assoc($query_produk);
            
            if (filter_var($wa,FILTER_VALIDATE_INT)) {
                $query_metode = mysqli_query($db, "SELECT * FROM metode_guest WHERE id = '$metode'");
                if (mysqli_num_rows($query_metode) == 1) {
                    $fetch_metode = mysqli_fetch_assoc($query_metode);
                    
                    $next = false;
                    
                    $order_id = 'INV' . rand(0000000,9999999);
                    $unik = rand(000,444);
                    if (isset($_SESSION['user'])) {
                        $user_guest = $_SESSION['user']['username'];
                    } else {
                        $user_guest = 'none';
                    }
                    
                    $query_harga = mysqli_query($db, "SELECT * FROM harga_guest WHERE layanan_id = '$produk' AND metode_id = '$metode'");
                    if (mysqli_num_rows($query_harga) !== 1) {
                        $fetch_harga = mysqli_fetch_assoc($query_harga);
                        if($_SESSION['user']['level'] == "Reseller"){
                            $harga_real = (int)$fetch_produk['harga_reseller'];
                        }else if($_SESSION['user']['level'] == "Vip" || $_SESSION['user']['level'] == "Admin" || $_SESSION['user']['level'] == "Lock"){
                            $harga_real = (int)$fetch_produk['harga_premium'];
                        }else if($_SESSION['user']['level'] !== "Reseller" || $_SESSION['user']['level'] !== "Admin" || $_SESSION['user']['level'] !== "Vip"){
                            $harga_real = (int)$fetch_produk['harga'];
                        }
                    }else{
                        $harga_real = $fetch_harga['harga'];
                    }
                    $uss = $db->query("SELECT * FROM users WHERE id='".$_SESSION['user']['id']."'")->fetch_assoc();
                    if($fetch_metode['metode'] == 'Saldo Akun'){
                        if($user_guest != 'none'){
                            if($uss['saldo'] < $harga_real){
                                $_SESSION['alert'] = ['danger', 'Failed!', 'Saldo Tidak Mencukupi'];
                            }else{
                        	    $saldo = $uss['saldo'] - $harga_real;
                        	    $db->query("UPDATE users SET saldo='$saldo' WHERE id='".$_SESSION['user']['id']."'");
                        	    $db->query("INSERT INTO `history_balance`(`id`, `user`, `nominal`, `aksi`, `tanggal`) VALUES (null,'$user_guest','$harga_real','-','$date')");
                        	    $next = true;
                            }
                        }else{
                            $_SESSION['alert'] = ['danger', 'Failed!', 'Silahkan Login Terlebih Dahulu'];
                        }
                    }else if($fetch_metode['metode'] == 'OVO'){
                        	$harga_real = $fetch_produk['harga'] + $unik;
                       		$pay_url = $fetch_metode['rek'];
                        	$next = true;
                        }else if($fetch_metode['metode'] == 'GOPAY'){
                        	$harga_real = $fetch_produk['harga'] + $unik;
                        	$pay_url = $fetch_metode['rek'];
                        	$next = true;
                        }else if($fetch_metode['metode'] == 'DANA'){
                        	$harga_real = $fetch_produk['harga'] + $unik;
                        	$pay_url = $fetch_metode['rek'];
                        	$next = true;
                        }else if($fetch_metode['metode'] == 'SHOPEEPAY'){
                        	$harga_real = $fetch_produk['harga'] + $unik;
                        	$pay_url = $fetch_metode['rek'];
                        	$next = true;
                    } else if ($fetch_metode['sistem'] == 'Tripay') {
                    	$Trip = $db->query("SELECT * FROM payment WHERE code='Tripay'")->fetch_assoc();
                    	$link = 'https://tripay.co.id/api/transaction/create';
                        $result = $curl->connectTripayPost($link,['Authorization: Bearer '.$Trip['api_key']],['method' => $fetch_metode['kode'],'merchant_ref' => $order_id,'amount' => $harga_real,'customer_name' => $user_guest,'customer_email' => 'email@gmail.com','customer_phone' => $wa,'order_items' => array(['sku' => 'LS','name' => $fetch_produk['layanan'],'price' => $harga_real,'quantity' => 1]),'return_url' => base_url() . 'id/check?invoice=' . $order_id,'expired_time' => (time() + (24 * 60 * 60)),'signature' => hash_hmac('sha256', $Trip['merchant_id'].$order_id.$harga_real, $Trip['api_id'])]);
                        if ($result['success'] == true) {
                            if (array_key_exists('qr_string', $result['data'])) {
                                $isi = $result['data']['qr_string'];
                                $gen = md5(uniqid(random(40),true));
                                $nama = $gen.'.png';
                                $pay_url = $nama;
                                QRcode::png($isi,'../../assets/qris/'.$nama,QR_ECLEVEL_L,4);
                            }else {
                                $pay_url = $result['data']['pay_code'];
                            }
                            $next = true;
                        } else {
                            
                            echo 'Response Tripay: '.$result['message'];
                            die;
                            
                            // $SESSION['alert'] = ['danger','Failed!', 'Response Tripay: '.$result['message']];
                        }
                    } else {
                        $next = true;
                    }
                    
                    if ($next === true) {
                        
                        if (isset($pay_url)) {
                            $rek = $pay_url;
                        } else {
                            $rek = !empty($fetch_metode['rek']) ? $fetch_metode['rek'] : '-';
                        }
                        
                        if($fetch_metode['metode'] != 'Saldo Akun'){
                            $db->query("INSERT INTO `pembelian_guest`(`id`, `username`, `phone`, `order_id`, `metode_id`, `metode`, `rek`, `games`, `layanan_id`, `layanan`, `sku`, `target`, `additional_target`, `harga`, `status`,`provider`, `sn`, `error_msg`, `date_create`, `date_process`, `date_update`) VALUES (null,'$user_guest','$wa','$order_id','".$fetch_metode['id']."','".$fetch_metode['metode']."','$rek','".$fetch_produk['operator']."','".$fetch_produk['id']."','".$fetch_produk['layanan']."','".$fetch_produk['service_id']."','$target', '$additional_target','$harga_real','Pending','".$fetch_produk['provider']."','-','none','$date','$date','$date')");
                        }else{
                            
                            $DFS = mysqli_query($db, "SELECT * FROM provider WHERE code = 'DF'");
                            $DF = mysqli_fetch_assoc($DFS);
                            
                            $df_user = $DF['api_id'];
                            $df_key = $DF['api_key'];
                            
                            $post_data = json_encode([
                                'username' => $df_user,
                                'buyer_sku_code' => $fetch_produk['service_id'],
                                'customer_no' => $target . $additional_target,
                                'ref_id' => $order_id,
                                'sign' => md5($df_user.$df_key.$order_id)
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
                            
                            if ($result) {
                                
                                if ($result['data']['status'] == 'Gagal') {
                                    $sn = 'DigiFlazz : ' . $result['data']['message'];
                                } else {
                                    $sn = 'DigiFlazz : ';
                                    $sn .= $result['data']['sn'] !== '' ? $result['data']['sn'] : $result['data']['message'];
                                }
                            } else {
                                $sn = 'Gagal terkoneksi ke DigiFlazz';
                            }
                            
                            $db->query("INSERT INTO `pembelian_guest`(`id`, `username`, `phone`, `order_id`, `metode_id`, `metode`, `rek`, `games`, `layanan_id`, `layanan`, `sku`, `target`, `additional_target`, `harga`, `status`,`provider`, `sn`, `error_msg`, `date_create`, `date_process`, `date_update`) VALUES (null,'$user_guest','$wa','$order_id','".$fetch_metode['id']."','".$fetch_metode['metode']."','$rek','".$fetch_produk['operator']."','".$fetch_produk['id']."','".$fetch_produk['layanan']."','".$fetch_produk['service_id']."','$target', '$additional_target','$harga_real','Processing','".$fetch_produk['provider']."','$sn','none','$date','$date','$date')");
                        }
                        $wapi = $db->query("SELECT * FROM options WHERE opt_name='tp-key'")->fetch_assoc();
                        $wap = $db->query("SELECT * FROM options WHERE opt_name='tp-phone'")->fetch_assoc();
                        if($fetch_metode['metode'] == "Saldo Akun"){
                            $stat = "Processing";
                        }else{
                            $stat = "Pending";
                        }
                        if(!$additional_target){
                            $targets = $target;
                        }else{
                            $targets = $target.'('.$additional_target.')';
                        }
                        if($pay_url !== $nama){
                            $WhatsApp->sendMessage('https://wabot.myrigaming.my.id/',$wapi['opt_value'],$wap['opt_value'],$wa,"*Rincian Pesanan*\n- Order ID  : *".$order_id."*\n- ID User   : *".$targets."*\n- Produk    : *".$fetch_produk['layanan']."*\n- Metode    : *".$fetch_metode['metode']."*\n- Rekening  : *".$rek."*\n- Harga  : *Rp. ".number_format($harga_real,0,',','.')."*\n- Status    : *".$stat."*\n- Tanggal   : *".$date."*\n*Informasi selengkapnya silahkan cek link dibawah*\n".base_url('/id/check?invoice='.$order_id)."\n*BY ".config('web','title')."*");
                        }else{
                            $WhatsApp->sendPicture('https://wabot.myrigaming.my.id/',$wapi['opt_value'],$wap['opt_value'],$wa,"*Rincian Pesanan*\n- Order ID  : *".$order_id."*\n- ID User   : *".$targets."*\n- Produk    : *".$fetch_produk['layanan']."*\n- Metode    : *".$fetch_metode['metode']."*\n- Harga  : *Rp. ".number_format($harga_real,0,',','.')."*\n- Status    : *".$stat."*\n- Tanggal   : *".$date."*\n*Informasi selengkapnya silahkan cek link dibawah*\n".base_url('/id/check?invoice='.$order_id)."\n*BY ".config('web','title')."*",base_url('/assets/qris/'.$pay_url),"image");
                        }
                        if (isset($pay_url)) {
                            $_SESSION['alert'] = ['success', 'Success!', 'Pembelian Berhasil'];
                            header('location:/id/check?invoice=' . $order_id);
                        } else {
                            $_SESSION['alert'] = ['success', 'Success!', 'Berikut detail pesanan kamu.'];
                            header('location:/id/check?invoice=' . $order_id);
                        }
                    } else {
                        $_SESSION['alert'] = ['danger', 'Failed!', 'Pembelian gagal dilakukan.'];
                    }
                } else {
                    $_SESSION['alert'] = ['danger', 'Failed!', 'Metode tidak ditemukan.'];
                }
            } else {
                $_SESSION['alert'] = ['danger', 'Failed!', 'Nomor WhatsApp tidak sesuai.'];
            }
        } else {
            $_SESSION['alert'] = ['danger', 'Failed!', 'Nominal tidak ditemukan.'];
        }
    }
}

include '../../layouts/header.php';
?>
	<form id="form-order" class="form-horizontal" action="?" method="POST">
    	<div class="row justify-content-center">
    	    <div class="col-md-12 col-xl-12 col-12">
    	        <div class="row">
        	            <div class="col-xl-4 col-md-4">
            	        <div class="card">
            	            <div class="card-body">
            	                <div class="text-center mb-2">
            	                    <img src="/assets/games/<?= $fetch_games['img']; ?>" style="max-width: 150px;border-radius: 8px;">
            	                </div>
            	                <h5><?= $fetch_games['name']; ?></h3>
            	                <span class="d-block mb-1" style="background:#7367F0;width: 60px;height: 5px;border-radius: 10px;"></span>
            	                <?= $fetch_games['keterangan']; ?>
            	            </div>
            	        </div>
            	        <div class="card d-none d-md-block d-xl-block">
            	            <div class="card-header">
            	                <h5 class="card-title"> Game Lainnya</h5>
            	            </div>
            	            <div class="card-body">
            	                <?php
            	                $query_rec_games = mysqli_query($db, "SELECT * FROM games_guest ORDER BY rand() LIMIT 6"); 
            	                while($fetch_rec_games = mysqli_fetch_assoc($query_rec_games)):
            	                    if($fetch_rec_games['slug'] !== $slug){
            	                ?>
            	                <a href="/id/product/<?= $fetch_rec_games['slug']; ?>" style="cursor: pointer;">
            	                    <div class="border p-1" style="margin-bottom: 5px;">
                	                    <img src="/assets/games/<?= $fetch_rec_games['img']; ?>" style="width: 30px;border-radius: 8px;float: left;margin-right: 8px;">
                	                    <h5 style="margin-top: 5px;"><?= $fetch_rec_games['name']; ?></h5>
                	                </div>
            	                </a>
            	                <?php };?>
            	                <?php endwhile; ?>
            	            </div>
            	        </div>
            	        </div>
                        <?php include('../target/'.$fetch_games['sistem_id'].'.php');?>
                        <div class="card">
                            <div class="card-header">
                                <h5 class="card-title">
                                    <i class="mdi mdi-numeric-2-box-multiple-outline text-primary"></i>
                                    Pilih Nominal
                                </h5>
                            </div>
                            <div class="card-body">
                                <div class="row">
                                            <?php
                                    $i = 1;
                                    $query_product = mysqli_query($db, "SELECT * FROM layanan_pulsa WHERE operator = '".$fetch_games['product']."' AND tipe='".$fetch_games['tipe_product']."' ORDER BY harga ASC");
                                    while($fetch_product = mysqli_fetch_assoc($query_product)) :
                                    ?>
                                    <?php if (mysqli_num_rows($query_harga) !== 1) {
                        $fetch_harga = mysqli_fetch_assoc($query_harga);
                        if($_SESSION['user']['level'] == "Reseller"){
                            $harga_real = (int)$fetch_product['harga_reseller'];
                        }else if($_SESSION['user']['level'] == "Vip" || $_SESSION['user']['level'] == "Admin"){
                            $harga_real = (int)$fetch_product['harga_premium'];
                        }else if($_SESSION['user']['level'] !== "Reseller" || $_SESSION['user']['level'] !== "Admin" || $_SESSION['user']['level'] !== "Vip"){
                            $harga_real = (int)$fetch_product['harga'];
                        }?>
                            <div class="just-pay-form col-5 ml-auto mr-auto" style="border-radius: 8px;margin-bottom: 8px;box-shadow: 0 4px 24px 0 rgb(34 41 47 / 10%);" id="produk-<?= $fetch_product['id']; ?>" onclick="pilih_produk('<?= $fetch_product['id']; ?>');">
                                    
                                                <?php if($fetch_product['img'] == 0):?>
                                                <div class="just-pay-text">
                                                <div class="just-pay-label" style="font-size:10px;" id="produk-<?= $fetch_product['id']; ?>"><?= $fetch_product['layanan'];?></div>
                                                <div class="just-pay-price" style="font-size:9px;color:#f29b18;">Rp. <?= number_format($harga_real,0,',','.');?></div>
                                                </div>
                                                <?php else:?>
                                                <div class="just-pay-text">
                                                <div class="just-pay-label" style="font-size:10px;" id="produk-<?= $fetch_product['id']; ?>"><?= $fetch_product['layanan'];?></div>
                                                <div class="just-pay-price" style="font-size:9px;color:#f29b18;">Rp. <?= number_format($harga_real,0,',','.');?></div>
                                                </div>
                                                <!-- sebelumnya di koment -->
                                               <div class="just-pay-br"></div>
                                                <div class="just-pay-img">
                                                <img src="<?= base_url('/assets/produk/'.$fetch_product['img']);?>" class="just-pay-imgg">
                                                </div>
                                                <?php endif;?>
                                                </div>
                                             <?php }; ?>
                                    <?php endwhile; ?>
                                    <?php if (mysqli_num_rows($query_product) == 0): ?>
                                    <div class="col-md-12">
                                        <div class="alert alert-warning py-1 text-center">
                                            <b>Produk belum tersedia</b>
                                        </div>
                                    </div>
                                    <?php endif; ?>
                                </div>
                            </div>
                        </div>
                        <div class="card">
                            <div class="card-header">
                                <h5 class="card-title">
                                    <i class="mdi mdi-numeric-3-box-multiple-outline text-primary"></i>
                                    Metode Pembayaran
                                </h5>
                            </div>
                            <div class="card-body">
                                <div class="accordion" id="metode-guest">
                                    <?php
                                    $i = 1;
                                    $query_tipe_metode = mysqli_query($db, "SELECT DISTINCT tipe FROM metode_guest"); 
                                    while($fetch_tipe_metode = mysqli_fetch_assoc($query_tipe_metode)):
                                    $query_metode = mysqli_query($db, "SELECT * FROM metode_guest WHERE tipe = '".$fetch_tipe_metode['tipe']."'");
                                    ?>
                                    <?php if (mysqli_num_rows($query_metode) !== 0): ?>
                                    <div class="mb-1 border" style="border-radius: 8px;">
                                        <div style="background:#7367F0;border-radius: 8px 8px 0 0;" class="mb-0 p-1 text-white collapsed" data-toggle="collapse" data-target="#collapse-<?= $i; ?>" aria-expanded="true" aria-controls="collapse-<?= $i; ?>">
                                            <b><?= $fetch_tipe_metode['tipe']; ?></b>
                                        </div>
                                        <div id="collapse-<?= $i; ?>" class="collapse p-1" aria-labelledby="headingOne" data-parent="#metode-guest">
                                            <?php while($fetch_metode = mysqli_fetch_assoc($query_metode)): ?>
                                            <div class="p-1 border box-metode" style="border-radius: 8px;margin-bottom: 8px;box-shadow: 0 4px 24px 0 rgb(115 103 240 / 10%);" id="metode-<?= $fetch_metode['id']; ?>" onclick="pilih_metode('<?= $fetch_metode['id']; ?>');">
                                                <img src="/assets/metode/<?= $fetch_metode['img']; ?>" width="55">
                                                <span class="float-right text-warning" style="font-weight: 500;font-size: 13px;" data-harga="" id="metode-harga-<?= $fetch_metode['id']; ?>"></span>
                                                <hr style="margin: 8px 0 !important;">
                                                <small><?= $fetch_metode['ket']; ?><br><i class="text-warning"><?= $fetch_metode['sub_ket']; ?></i></small>
                                            </div>
                                            <?php endwhile; ?>
                                        </div>
                                        <div class="p-1 text-right" style="border-radius: 0 0 8px 8px;">
                                            <?php 
                                            $query_metode_logo = mysqli_query($db, "SELECT * FROM metode_guest WHERE tipe = '".$fetch_tipe_metode['tipe']."'");
                                            while($fetch_metode_logo = mysqli_fetch_assoc($query_metode_logo)): 
                                            ?>
                                            <img src="/assets/metode/<?= $fetch_metode_logo['img']; ?>" width="40">
                                            <?php endwhile; ?>
                                        </div>
                                    </div>
                                    <?php endif;?>
                                    <?php $i++; endwhile; ?>
                                </div>
                            </div>
                        </div>
                        
                        <input type="hidden" id="input-produk" name="produk">
                        <input type="hidden" id="input-harga">
                        <input type="hidden" id="input-metode" name="metode">
                        
                        <div class="card">
                            <div class="card-header">
                                <h5 class="card-title">
                                    <i class="mdi mdi-numeric-4-box-multiple-outline text-primary"></i>
                                    <b>Konfirmasi Pesanan</b>
                                </h5>
                            </div>
                            <div class="card-body">
                                <div class="form-group">
                                    <label>Nomor Whatsapp</label>
                                    <input type="text" class="form-control" placeholder="628xxxxxxx" require name="wa" id="wa">
                                    <div class="mt-2">
                                    <span class="text-muted">Dengan membeli otomatis saya menyetujui <a href="/page/terms">Syarat Ketentuan</a></span>
                                    </div><br>
                                    <div class="g-recaptcha ml-auto mr-auto" data-size="20" data-sitekey="<?= $check['site'];?>"></div> 
                                     <br>
                                    <?php if ($fetch_games['validate_id'] !== 'Tydacks'): ?>
                                    <button type="button" class="btn waves-effect btn-block btn-lg btn-primary waves-light" onclick="confirm_order();"><i class="fas fa-cart-arrow-down"></i> Beli Sekarang</button>
                                    <?php else: ?>
                                    <button type="submit" class="btn waves-effect btn-block btn-lg btn-primary waves-light"><i class="fas fa-cart-arrow-down"></i> Beli Sekarang</button>
                                    <?php endif; ?>
                                </div>
                            </div>
                        </div>
                    </div>
    	        </div>
    	    </div>
        </div>
    </form>

<?php include_once '../../layouts/footer1.php'; ?>
    <div class="modal fade text-left" id="modal-petunjuk" tabindex="-1" role="dialog" aria-labelledby="myModalLabel1" aria-hidden="true" data-keyboard="false" data-backdrop="static">
        <div class="modal-dialog modal-dialog-centered" id="SModal-size" role="document">
            <div class="modal-content">
                <div class="modal-header">
                    <h4 class="modal-title" id="SModal-title">Petunjuk</h4>
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
                </div>
                <div class="modal-body">
                    <img src="<?= $petunjuk; ?>" class="w-100">
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-default" data-dismiss="modal"></button>
                </div>
            </div>
        </div>
    </div>
    <script type="text/javascript">
        
        function submit_order() {
            $("#form-order").submit();
        }
        
        function pilih_produk(id) {
            
            $(".just-pay-form").removeClass('btn-primary');
            $("#produk-" + id).addClass('btn-primary');
            
            $.ajax({
                url: '<?= base_url(); ?>id/ajax/get-harga.php',
                data: 'produk=' + id,
                type: 'POST',
                dataType: 'JSON',
                success: function(result) {
                    
                    $("#input-produk").val(id);
                    
                    for(var i = 0; i < result.length; i++) {
                        $("#metode-harga-" + result[i].id).html(result[i].harga);
                        $("#metode-harga-" + result[i].id).attr('data-harga', result[i].harga);
                    }
                }
            });
        }
        function btn_petunjuk() {
            $("#modal-petunjuk").modal('show');
        }
        function pilih_metode(id) {
            $(".box-metode").removeClass('metode-list');
            $(".box-metode").removeClass('border-primary');
            $("#method-select").remove();
            $("#metode-" + id).addClass('metode-list');
            $("#metode-" + id).addClass('border-primary');
            $("#metode-" + id).prepend('<span id="method-select" class="bg-primary"></span>');
            
            $("#input-metode").val(id);
            $("#input-harga").val($("#metode-harga-" + id).attr('data-harga'));
        }
	</script>
	<?php if ($fetch_games['validate_id'] !== 'Tydacks'): ?>
    <div class="modal fade text-left" id="modal-detail-user" tabindex="-1" role="dialog" aria-labelledby="myModalLabel1" aria-hidden="true" data-keyboard="false" data-backdrop="static">
        <div class="modal-dialog modal-dialog-centered" id="SModal-size" role="document">
            <div class="modal-content">
                <div class="modal-header">
                    <h4 class="modal-title" id="SModal-title">Detail pesanan</h4>
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
                </div>
                <div class="modal-body" id="SModal-body">
                    <p>Mohon konfirmasi Username anda sudah benar</p>
                    <table class="table">
                        <tr>
                            <th>Username</th>
                            <td id="mdu-user">-</td>
                        </tr>
                        <tr>
                            <th>ID</th>
                            <td id="mdu-target">-</td>
                        </tr>
                        <tr>
                            <th>Harga</th>
                            <td id="mdu-harga">-</td>
                        </tr>
                    </table>
                    <hr>
                    <h5 style="padding: 10px 0;">Total pembayaran</h5>
                    <h2 style="float: right;margin-top: -39px;" class="text-warning" id="mdu-harga2">-</h2>
                    
                    <p>(belum termasuk biaya admin)</p>
                    <hr>
                    <button class="btn btn-primary w-100" type="button" onclick="submit_order();">Bayar Sekarang</button>
                </div>
            </div>
        </div>
    </div>   
    
    <div class="modal fade text-left" id="modal-detail-user-loading" tabindex="-1" role="dialog" aria-labelledby="myModalLabel1" aria-hidden="true" data-keyboard="false" data-backdrop="static">
        <div class="modal-dialog modal-dialog-centered" id="SModal-size" role="document">
            <div class="modal-content">
                <div class="modal-header">
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
                </div>
                <div class="modal-body">
                    <div class="text-center">
                        <img src="https://c.tenor.com/I6kN-6X7nhAAAAAj/loading-buffering.gif" width="80"><br><br>
                        <h4 class="modal-title text-center">Mohon Tunggu</h4>
                    </div>
                </div>
            </div>
        </div>
    </div> 
    <script src="//cdn.jsdelivr.net/npm/sweetalert2@11"></script>

    <script> 
    
        function confirm_order() {
            var user = $("#target").val();
            var server = $("#server").val();
            var harga = $("#input-harga").val();
            var wa = $("#wa").val();
            
            if (user == '' || server == '') {
                Swal.fire('Gagal!', 'ID Player tidak boleh kosong', 'error');
            } else if (harga == '') {
                Swal.fire('Gagal!', 'Silahkan pilih metode pembayaran', 'error');
            } else if (wa == '') {
                Swal.fire('Gagal!', 'Silahkan isi Masukkan Nomor WhatsApp', 'error');
            } else if(wa.startsWith(1) || wa.startsWith(2) || wa.startsWith(3) || wa.startsWith(4) || wa.startsWith(5) || wa.startsWith(7) || wa.startsWith(8)|| wa.startsWith(9) || wa.startsWith(0)){
                Swal.fire('Gagal!', 'Harap Menggunakan Awalan 628', 'error');
            } else if(wa.length < 11){
                Swal.fire('Gagal!', 'Nomor Harus Lebih Dari 11', 'error');
            } else if(wa.length > 14){
                Swal.fire('Gagal!','Nomor Harus Kurang Dari 14', 'error');
            } else {
                
                if (server == undefined) {
                    server = '';
                }
                
                target = user;
                <?php if ($fetch_games['sistem_id'] !== 'A'): ?>
                target = user + '(' + server +')';
                <?php endif; ?>
                $("#mdu-target").text(target);
                $("#mdu-harga").text(harga);
                $("#mdu-harga2").text(harga);
                <?php if ($fetch_games['sistem_id'] !== 'A'): ?>
                target = user + '(' + server +')';
                <?php endif; ?>
                
                $("#modal-detail-user-loading").modal('show');
                
                $.ajax({
                    url: '/id/product/get-detail.php',
                    data: 'games=<?= $fetch_games['validate_id']; ?>&target='+user+'&server='+server,
                    type: 'POST',
                    dataType: 'JSON',
                    success: function(result) {
                        
                        $("#modal-detail-user-loading").modal('hide');
                        
                        if (result.status == "success") {
                            $("#mdu-user").text(result.result.username);
                            $('#modal-detail-user').modal();
                            Swal.fire('Success!','ID Player Ditemukan', 'success');
                        } else {
                            Swal.fire('Gagal', result.msg, 'error');
                        }
                    }
                });
            }
        }
        
    </script>
<?php endif; ?>