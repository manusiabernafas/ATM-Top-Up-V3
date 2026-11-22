<?php
session_start();
require_once '../mainconfig.php';
load('middleware', 'user');
$tanggal = date('Y-m-d H:i:s');
$username = $_SESSION['user']['username'];
$harga_ress = $db->query("SELECT * FROM options WHERE opt_name='harga_reseller'")->fetch_assoc();
$harga_prem = $db->query("SELECT * FROM options WHERE opt_name='harga_premium'")->fetch_assoc();
if ($_SESSION['user']['username'] = ""){
    header("location: ".base_url());
}else{

if (isset($_POST['up'])) {
		$post_level = $_POST['level'];
		if($post_level == "Reseller"){
		    $harga = $harga_ress['opt_value'];
		}else if($post_level == "Premium"){
		    $harga = $harga_prem['opt_value'];
		}
		if($_SESSION['user']['saldo'] < $harga){
		    $_SESSION['alert'] = ['danger','Failed!','Saldo Anda Tidak Mencukupi Untuk Upgrade ke '.$post_level];
		}else if($_SESSION['user']['level'] == "Vip" || $_SESSION['user']['level'] == "Admin"){
		    $_SESSION['alert'] = ['danger','Failed!','Upgrade Level Hanya Khusus Member dan Reseller '];
		}else{
		    if($post_level == "Reseller"){
		        $db->query("UPDATE users SET level='$post_level',saldo=saldo-$harga WHERE username='$username'");
		        $_SESSION['alert'] = ['success','Success!','Upgrade akun ke Reseller Berhasil'];
		        exit(header('location: '.base_url('/account/upgrade-level')));
		    }else if($post_level == "Vip"){
		        $db->query("UPDATE users SET level='$post_level',saldo=saldo-$harga WHERE username='$username'");
		        $_SESSION['alert'] = ['danger','Failed!!','Upgrade akun ke Vip Mohon Konfirmasi Ke Admin'];
		        exit(header('location: '.base_url('/account/upgrade-level')));
		    }
		}
}
}
	require_once '../layouts/header.php';
?>

                        <!-- Medal Card -->
                        <div class="row justify-content-center">
                        <div class="col-xl-4 col-md-6 col-12">
                            <div class="card card-congratulation-medal">
                                <div class="card-body">
                                    <h5>CURRENT LEVEL 🌟</h5>
                                    <p class="card-text font-small-3">Level Kamu Saat Ini</p>
                                    <div class="badge badge-glow badge-success">
                                      Rp.  <?= e($_SESSION['user']['saldo']) ?>
                                    </div><br>
                                    <br><button type="button" class="btn btn-primary"><?= e($_SESSION['user']['level']) ?></button>
                                    <img src="/assets/images/badge/vip.svg" class="congratulation-medal" alt="RIGAMING" />
                                </div>
                            </div>
                        </div>
                       </div>
                        <!--/ Medal Card -->

           <div class="row justify-content-center">
            <div class="col-12 col-md-8">
                <div class="card">
                    <div class="card-body">
                        <h4 class="m-t-0 text-center header-title"><i class=""></i> Upgrade Level</h4>
                        <form class="form-horizontal" method="POST">  	 
                            <div class="form-group">
                                <label class="col-md-12 control-label">Pilih Level</label>
	                            <div class="col-md-12">
		                            <select class="select form-control" name="level">
		                                <option value="0">Pilih...</option>
		                                <option value="Reseller">Reseller</option>
		                                <option value="Vip">Vip</option>
		                             </select>
	                            </div>
	                        </div>
	                        
	                        <div class="col-12">
                                <button type="submit" class="pull-right btn btn-block btn--md btn-primary waves-effect w-md waves-light" name="up">Upgrade</button>
                            </div>
		               </form>
		            </div>
	            </div>
	        </div>
	        </div>
	    <div class="row justify-content-center">
            <div class="col-12 col-md-8">
                <div class="card">
                    <div class="card-body">
                        <h4 class="header-title"><i class="fas fa-info-circle"></i> Informasi</h4>
                        
                        <font style="font-size: 0.95rem;">
                        <ul>
                            <li>Harap berhati-hati sistem ini otomatis jika kalian klik upgrade maka saldo anda langsung di potong oleh sistem.</li>
                            <li>Harga Reseller : <?= $harga_ress['opt_value'];?></li>  
                            <li>Harga Vip : <?= $harga_prem['opt_value'];?></li>  
                        </font>
                    </div>
                </div>
            </div>	        
    </div>	
<?php include_once '../layouts/footer.php'; ?>