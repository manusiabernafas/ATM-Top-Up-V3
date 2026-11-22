<?php

require '../../mainconfig.php';

$post = file_get_contents('php://input');

if ($post) {
    
    $data = json_decode($post, true);
    
    if ($data) {
        if (is_array($data)) {
            
            file_put_contents('benar-sampai', $post);
            
            $order_id = $data['data']['ref_id'];
            $status = $data['data']['status'];
            $sn = $data['data']['sn'];
            
            if (in_array($status, ['Sukses', 'Gagal'])) {
                
                $query_order = mysqli_query($db, "SELECT * FROM pembelian_guest WHERE order_id = '$order_id'");
                
                if (mysqli_num_rows($query_order) == 1) {
                    
                    $fetch_order = mysqli_fetch_assoc($query_order);
                    
                    $status = $status == 'Sukses' ? 'Success' : 'Canceled';
                    
                    mysqli_query($db, "UPDATE pembelian_guest SET status = '$status', sn = '$sn' WHERE id = '".$fetch_order['id']."'");
                }
            }
        }
    }
}