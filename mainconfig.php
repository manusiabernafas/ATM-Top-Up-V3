<?php
define("BASEPATH", __DIR__.'/system/');

$_CONFIG = [
	'db' => [ 
		'host' => 'localhost', 
		'username' => 'tridisos_gameshop', 
		'password' => 'tridisos_gameshop', 
		'name' => 'tridisos_gameshop' 
	],
];
require 'lib/phpqrcode/qrlib.php';
require_once BASEPATH.'core.php';
require_once BASEPATH.'helpers/db.php';
$_CONFIG = array_merge($_CONFIG, [
    'web' => [ 
		'environment' => 'production', 
		'url' => 'https://gameshoptopup.com', 
		'assets' => 'https://gameshoptopup.com/assets', 
		'title' => opt_get('dGl0bGVfd2Vi'), 
        'title_web' => opt_get('dGl0bGU='), 
		'description' => opt_get('ZGVzY3JpcHRpb24='), 
		'keywords' => opt_get('a2V5d29yZHM='), 
		'author' => opt_get('YXV0aG9y'), 
		'timezone' => 'Asia/Jakarta'
		],
]);
if(preg_match('#Mozilla/4.05 [fr] (Win98; I)#',$user_agent)
    || preg_match('/Java1.1.4/si',$user_agent)
    || preg_match('/MS FrontPage Express/si',$user_agent)
    || preg_match('/HTTrack/si',$user_agent)
    || preg_match('/IDentity/si',$user_agent)
    || preg_match('/HyperBrowser/si',$user_agent)
    || preg_match('/Lynx/si',$user_agent)
) die('Lynch Store');