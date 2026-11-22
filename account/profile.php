<?php

session_start();
require_once '../mainconfig.php';
// load('middleware', 'csrf');
load('middleware', 'user');

	
if (isset($_POST['save_general'])) {
	$email = $db->real_escape_string(e(@$_POST['email']));
	$phone = $db->real_escape_string(e(@$_POST['phone']));
	if (!$phone || !$email) {
		$_SESSION['alert'] = ['danger', 'Failed!', 'Masih ada form kosong.'];
	} else if ($_SESSION['user']['level'] == 'Lock') {
                        $_SESSION['alert'] = ['danger', 'Failed!', 'your account has been locked.'];
        } else {
		$update_general = $db->query("UPDATE users SET email='$email',phone='$phone' WHERE id = '{$_SESSION['user']['id']}'");
		if ($update_general === true) {
			$_SESSION['user']['email'] = $email;
			$_SESSION['alert'] = ['success', 'Success!', 'Edit profile berhasil.'];
		} else {
			$_SESSION['alert'] = ['danger', 'Failed!', 'System is busy, please try again later.'];
		}
	}
   		
} else if (isset($_POST['save_password'])) {
	$post_password = $db->real_escape_string(e(@$_POST['password']));
	$post_new_password = $db->real_escape_string(e(@$_POST['new-password']));
	$post_confirm_new_password = $db->real_escape_string(e(@$_POST['confirm-new-password']));
	
	if (!$post_password || !$post_new_password || !$post_confirm_new_password) {
		$_SESSION['alert'] = ['danger', 'Failed!', 'Masih ada form kosong.'];
	} else if ($post_new_password !== $post_confirm_new_password) {
		$_SESSION['alert'] = ['danger', 'Failed!', 'Konfirmasi password tidak sama.'];
        } else if ($_SESSION['user']['level'] == 'Lock') {
                        $_SESSION['alert'] = ['danger', 'Failed!', 'your account has been locked.'];
        } else if (password_verify($post_password, $_SESSION['user']['password']) === false) {
		$_SESSION['alert'] = ['danger', 'Failed!', 'Wrong Old Password.'];
	} else {
		$password = password_hash($post_new_password, PASSWORD_DEFAULT);
		$update_password = $db->query("UPDATE users SET password = '{$password}' WHERE id = '{$_SESSION['user']['id']}'");
		if ($update_password === true) {
			$_SESSION['user']['password'] = $password;
			$_SESSION['alert'] = ['success', 'Success!', 'Edit profile berhasil.'];
		} else {
			$_SESSION['alert'] = ['danger', 'Failed!', 'System is busy, please try again later.'];
		}
	}
}
if(isset($_POST['api_button'])){
    if(isset($_POST['whitelist'])){
        $whitelist = $_POST['whitelist'];
        $user = $_SESSION['user']['username'];
        $db->query("UPDATE users SET ip_static='{$whitelist}' WHERE username='{$user}'");
        $_SESSION['alert'] = ['success','Success!', 'Whitelist IP Berhasil'];
        header("Location: ".base_url('/account/profile'));
    }else{
        $_SESSION['alert'] = ['danger','Failed!','Masih Ada Form Yang Kosong'];
        header("Location: ".base_url('/account/profile'));
    }
}
if(isset($_POST['generate_apiid'])) {
    $api_id = random(15);
    $user = $_SESSION['user']['username'];
        if($db->query("UPDATE users SET api_id = '$api_id' WHERE username = '$user'") == true) {
            $_SESSION['alert'] = ['success','Success!', 'Berhasil Generate API ID'];
            header("Location: ".base_url('/account/profile'));
        } else {
            $_SESSION['alert'] = ['danger','Failed!', 'Gagal Generate API ID'];
            header("Location: ".base_url('/account/profile'));
        }
    }
if(isset($_POST['generate_apikey'])) {
    $api_key = random(64);
    $user= $_SESSION['user']['username'];
    if($db->query("UPDATE users SET api_key = '$api_key' WHERE username = '$user'") == true) {
            $_SESSION['alert'] = ['success','Success!', 'Berhasil Generate API KEY'];
            header("Location: ".base_url('/account/profile'));
        } else {
            $_SESSION['alert'] = ['danger','Failed!', 'Gagal Generate API KEY'];
            header("Location: ".base_url('/account/profile'));
        }
    }
include_once '../layouts/header.php'; ?> 
    <div class="row">
        <div class="col-md-3 mb-2 mb-md-0">
            <ul class="nav nav-pills flex-column nav-left">
                <li class="nav-item">
                    <a class="nav-link active" id="account-pill-general" data-toggle="pill" href="#account-horizontal-general" aria-expanded="true">
                        <i data-feather="user" class="font-medium-3 mr-1"></i>
                            <span class="font-weight-bold">Detail</span>
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" id="account-pill-password" data-toggle="pill" href="#account-horizontal-password" aria-expanded="false">
                        <i data-feather="lock" class="font-medium-3 mr-1"></i>
                        <span class="font-weight-bold">Ubah Password</span>
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" id="account-pill-api" data-toggle="pill" href="#account-horizontal-api" aria-expanded="false">
                        <i data-feather="code" class="font-medium-3 mr-1"></i>
                        <span class="font-weight-bold">Pengaturan API</span>
                    </a>
                </li>
            </ul>
        </div>
        <div class="col-md-9">
            <div class="card">
                <div class="card-body">
                    <div class="tab-content">
                        <div role="tabpanel" class="tab-pane active" id="account-horizontal-general" aria-labelledby="account-pill-general" aria-expanded="true">
                            <form class="validate-form mt-2" method="POST">
                                <input type="hidden" id="csrf_token" name="csrf_token" value="<?= csrf_token() ?>">
                                <div class="row">
                                    <div class="col-12 col-sm-6">
                                        <div class="form-group">
                                            <label>Nomer HP</label>
                                            <input type="text" class="form-control" name="phone" value="<?= e($_SESSION['user']['phone']) ?>">
                                        </div>
                                    </div>
                                    <div class="col-12 col-sm-6">
                                        <div class="form-group">
                                            <label>Email</label>
                                            <input type="email" class="form-control" value="<?= e($_SESSION['user']['email']) ?>">
                                        </div>
                                    </div>
                                    <div class="col-12 col-sm-6">
                                        <div class="form-group">
                                            <label>Level</label>
                                            <input type="text" class="form-control" value="<?= e($_SESSION['user']['level']) ?>" disabled>
                                        </div>
                                    </div>
                                    <div class="col-12 col-sm-6">
                                        <div class="form-group">
                                            <label>Saldo</label>
                                            <input type="text" class="form-control" name="saldo" value="<?= e($_SESSION['user']['saldo']) ?>" disabled>
                                        </div>
                                    </div>
                                    <div class="col-12">
                                        <button type="submit" name="save_general" class="btn btn-primary mr-1 mt-1">Submit</button>
                                        <button type="reset" class="btn btn-outline-secondary mt-1">Cancel</button>
                                    </div>
                                </div>
                            </form>
                        </div>
                        <div class="tab-pane fade" id="account-horizontal-password" role="tabpanel" aria-labelledby="account-pill-password" aria-expanded="false">
                            <form class="validate-form" method="POST">
                                <input type="hidden" id="csrf_token" name="csrf_token" value="<?= csrf_token() ?>">
                                <div class="row">
                                    <div class="col-12">
                                        <div class="form-group">
                                            <label>Konfirmasi Password Lama</label>
                                            <div class="input-group form-password-toggle input-group-merge">
                                                <input type="password" class="form-control" name="password" placeholder="Password Lama" required>
                                                <div class="input-group-append">
                                                    <div class="input-group-text cursor-pointer">
                                                        <i data-feather="eye"></i>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-12 col-sm-6">
                                        <div class="form-group">
                                            <label>Password Baru</label>
                                            <div class="input-group form-password-toggle input-group-merge">
                                                <input type="password" name="new-password" class="form-control" placeholder="Password Baru">
                                                <div class="input-group-append">
                                                    <div class="input-group-text cursor-pointer">
                                                        <i data-feather="eye"></i>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-12 col-sm-6">
                                        <div class="form-group">
                                            <label>Konfirmasi Password Baru</label>
                                            <div class="input-group form-password-toggle input-group-merge">
                                                <input type="password" class="form-control" name="confirm-new-password" placeholder="Password Baru">
                                                <div class="input-group-append">
                                                    <div class="input-group-text cursor-pointer"><i data-feather="eye"></i></div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-12">
                                        <button type="submit" name="save_password" class="btn btn-primary mr-1 mt-1">Submit</button>
                                        <button type="reset" class="btn btn-outline-secondary mt-1">Cancel</button>
                                    </div>
                                </div>
                            </form>
                        </div>
                        <div class="tab-pane fade" id="account-horizontal-api" role="tabpanel" aria-labelledby="account-pill-api" aria-expanded="false">
                            <form class="validate-form" method="POST">
                                <input type="hidden" id="csrf_token" name="csrf_token" value="<?= csrf_token() ?>">
                                <div class="row">
                                    <div class="col-12 col-sm-12">
                                        <div class="form-group">
                                            <label>Api Key</label>
                                            <div class="input-group form-password-toggle input-group-merge">
                                                <input type="text" name="api_key" class="form-control" value="<?= e($_SESSION['user']['api_key']) ?>" disabled>
                                                <div class="input-group-append">
                                                    <button type="submit" name="generate_apikey" class="btn btn-primary waves-effect waves-light">
                                                            <i class="fas fa-random"></i>
                                                        </button>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    <div class="col-12 col-sm-12">
                                        <div class="form-group">
                                            <label>Api Id</label>
                                                <div class="input-group form-password-toggle input-group-merge">
                                                <input type="text" name="api_id" class="form-control" value="<?= e($_SESSION['user']['api_id']) ?>" disabled>
                                                <div class="input-group-append">
                                                    <button type="submit" name="generate_apiid" class="btn btn-primary waves-effect waves-light">
                                                            <i class="fas fa-random"></i>
                                                        </button>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    <div class="col-12">
                                            <div class="alert bg-primary p-1" role="alert">
                                                <i style="color:white;" class="fas fa-info-circle align-middle"></i>
                                                <span style="color:white;">Lebih dari 1 IP Statis?<br>Pisahkan setiap IP dengan koma (,) Contoh: 192.1.1.1,192.1.1.2</span>
                                                
                                            </div>
                                        </div>
                                    <div class="col-12">
                                        <div class="form-group">
                                            <label>Whitelist IP</label>
                                                <input type="text" name="whitelist" class="form-control" placeholder="192.168.1.1" value="<?= e($_SESSION['user']['ip_static'])?>">
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-12">
                                        <button type="submit" name="api_button" class="btn btn-primary mr-1 mt-1">Submit</button>
                                        <button type="reset" class="btn btn-outline-secondary mt-1">Cancel</button>
                                    </div>
                                </div>
                            </form>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
<?php include_once '../layouts/footer.php'; ?>
