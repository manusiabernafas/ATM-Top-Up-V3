<?php

if (isset($_POST['games'])) {
    
    $id = '';
    if (isset($_POST['target'])) {
        $id = $_POST['target'];
    }
    
    $server = '';
    if (isset($_POST['server'])) {
        $server = $_POST['server'];
    }
    
    $curl_data = [
        "api_key" => "YhqtSaLi5IfK6XA3TE84x1bDVnRFPc2Gklor9WejUyuv0wNgzCs7ZHmOJdpM",
        "game" => $_POST['games'],
        "user_id" => $id,
        "zone_id" => $server
    ];
    
    $ch = curl_init();
    curl_setopt($ch,CURLOPT_URL,'https://checker.bopanel.com/api/v1/check-game');
    curl_setopt($ch,CURLOPT_HTTPHEADER,['Content-Type: application/x-www-form-urlencoded']);
    curl_setopt($ch,CURLOPT_POST,true);
    curl_setopt($ch,CURLOPT_POSTFIELDS,http_build_query($curl_data));
    curl_setopt($ch,CURLOPT_RETURNTRANSFER,true);
    curl_setopt($ch,CURLOPT_FOLLOWLOCATION,true);
    
    $result = curl_exec($ch);
    
    echo $result;
}