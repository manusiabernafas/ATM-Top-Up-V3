<?php
require '../mainconfig.php';
if (isset($_POST['register'])) {
    $post_name = $_POST['name'];
	$post_user = $_POST['user'];
	$post_pass = $_POST['pass'];
	$post_email = $_POST['email'];
	$post_phone = $_POST['phone'];
	$date = date('Y-m-d H:i:s');
	$exp = date('Y-m-d H:i:s');
	$check_data = $db->query("SELECT * FROM users ORDER BY id DESC")->fetch_assoc();
    if ($post_user == $check_data['username']){
        $_SESSION['alert'] = ['danger', 'Failed!', 'Username Sudah Terdaftar Sebelumnya'];
    }else if($post_email == $check_data['email']){
        $_SESSION['alert'] = ['danger', 'Failed!', 'Email Sudah Terdaftar Sebelumnya'];
    }else if($post_phone == $check_data['phone']){
        $_SESSION['alert'] = ['danger', 'Failed!', 'Nomor Sudah Terdaftar Sebelumnya'];
    }else{
    	if  (!$post_user || !$post_name || !$post_pass || !$post_email || !$post_phone){
		    $_SESSION['alert'] = ['danger', 'Failed!', 'Masih Ada Form Kosong'];
	    } else {
				$api = md5(uniqid(random(30),true));
				$api_id = md5(uniqid(random(100),true));
				$password = password_hash($post_pass, PASSWORD_DEFAULT);
				$db->query("INSERT INTO users VALUES('','$post_name', '$post_email','$post_phone','$post_user', '$password', '0', '0','Member','active','YES','$api','$api_id','0','0','$date','$exp')");
				$_SESSION['alert'] = ['success', 'Success!', 'Akun Berhasil Dibuat'];
	    }
    }
}