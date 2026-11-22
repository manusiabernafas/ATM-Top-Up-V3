<?php
require_once '../mainconfig.php';
if (!empty($_SERVER['HTTP_X_REQUESTED_WITH']) AND strtolower($_SERVER['HTTP_X_REQUESTED_WITH']) == 'xmlhttprequest') {
	$table = 'layanan_pulsa';
	$primaryKey = 'id';
	$columns = array(
	    array( 'db' => 'service_id', 'dt' => 0, 'formatter' => function($i){
	        return "<center>$i</center>";
	    }),
	    array( 'db' => 'operator', 'dt' => 1, 'formatter' => function($i){
	        return "<center>$i</center>";
	    }),
		array( 'db' => 'layanan', 'dt' => 2),
		array( 'db' => 'harga', 'dt' => 3, 'formatter' => function($i) {
			return "<center>Rp ".number_format($i,0,',','.')."</center>";
		}),
		array( 'db' => 'harga_reseller', 'dt' => 4,'formatter' => function($w) {
			return "<center>Rp ".number_format($w,0,',','.')."</center>";
		}),
		array( 'db' => 'harga_premium', 'dt' => 5,'formatter' => function($w) {
			return "<center>Rp ".number_format($w,0,',','.')."</center>";
		}),
		array( 'db' => 'status', 'dt' => 6, 'formatter' => function($s) {
            if ($s === "Normal") {
                return '<center><div class="badge badge-success">Normal</div></center>';
            }
        })		
	);
	require_once '../system/helpers/ssp.class.php';
	$sql_details = array(
		'user' => $_CONFIG['db']['username'],
		'pass' => $_CONFIG['db']['password'],
		'db'   => $_CONFIG['db']['name'],
		'host' => $_CONFIG['db']['host']
	);
	$joinQuery = null;
	$extraWhere = '';
	$groupBy = '';
	$having = '';
	print(json_encode(
		SSP::simple( $_GET, $sql_details, $table, $primaryKey, $columns, $joinQuery, $extraWhere, $groupBy, $having )
	));
} else {
	exit("No direct script access allowed!");
}