<?php
$check_user = $db->query("SELECT * FROM users WHERE username = '{$session}'");
$data_user = $check_user->fetch_assoc();

$check_reCapcha = $db->query("SELECT * FROM reCapcha WHERE id = '1'");
$data_reCapcha = $check_reCapcha->fetch_assoc();

?>