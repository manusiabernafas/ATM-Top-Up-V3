<?php
session_start();
require_once 'mainconfig.php';

if($_SESSION['user']['level'] == ""){
 header("location: ".base_url('/id'));
}else{
    header("location: ".base_url('/id'));
}
$_SESSION['user'] = $data_user;
$check_null = mysqli_query($db, "SELECT * FROM information");
$data_null = mysqli_fetch_assoc($check_null);
$query_slide = mysqli_query($db, "SELECT * FROM slider WHERE posisi = 'Login'");
; ?>