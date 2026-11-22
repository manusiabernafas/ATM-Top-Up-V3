<?php defined("BASEPATH") or exit("No direct script access allowed."); ?>
<?php
$start_time = microtime(TRUE); if (isset($_SESSION['user'])) {
	$check_notifications = $db->query("SELECT * FROM user_notifications WHERE username = '{$_SESSION['user']['username']}' ORDER BY created_at DESC LIMIT 5");
} 

$check_reCapcha = $db->query("SELECT * FROM reCapcha WHERE id = '1'");
$data_reCapcha = $check_reCapcha->fetch_assoc();

function level($s) {
    if ($s === "Admin") {
        return 'Admin <i class="mdi mdi-checkbox-multiple-marked-circle text-success"></i> ';
    } else if ($s === "Reseller") {
        return 'Reseller <i class="mdi mdi-checkbox-multiple-marked-circle text-success"></i> ';
    } else if ($s === "Vip") {
        return 'Vip <i class="mdi mdi-checkbox-multiple-marked-circle text-success"></i> ';
    } else if ($s === "Member") {
        return 'Member';
    } else {
        return 'Lock <i class="mdi mdi-lock text-danger"></i>';
    }
}  

?>
<!DOCTYPE html>
<html class="loading" lang="en" data-textdirection="ltr">
	<head>
	    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
	    <meta http-equiv="X-UA-Compatible" content="IE=edge">
	    <meta name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=0, minimal-ui">
	    <meta name="description" content="<?= config('web', 'description') ?>">
	    <meta name="author" content="<?= config('web', 'author') ?>">
	    <meta name="robots" content="index, follow">

	    <title><?= config('web', 'title_web') ?></title>
<script async src="https://pagead2.googlesyndication.com/pagead/js/adsbygoogle.js?client=ca-pub-4103462556162111"
     crossorigin="anonymous"></script>
	    <link rel="shortcut icon" type="image/x-icon" href="<?= opt_get('aWNvbi13ZWI=') ?>">
	    <link rel="stylesheet" href="<?= asset('/fonts/Montserrat.css?family=Montserrat:ital,wght@0,300;0,400;0,500;0,600;1,400;1,500;1,600') ?>">
	    <link rel="stylesheet" type="text/css" href="<?= asset('/vendors/css/vendors.min.css') ?>">

	    <!-- BEGIN: Page Vendor CSS -->
	    <link rel="stylesheet" type="text/css" href="<?= asset('/vendors/css/animate/animate.min.css') ?>">
	    <link rel="stylesheet" type="text/css" href="<?= asset('/vendors/css/charts/apexcharts.css') ?>">
	    <link rel="stylesheet" type="text/css" href="<?= asset('/vendors/css/editors/quill/katex.min.css') ?>">
	    <link rel="stylesheet" type="text/css" href="<?= asset('/vendors/css/extensions/dragula.min.css') ?>">
	    <link rel="stylesheet" type="text/css" href="<?= asset('/vendors/css/extensions/jquery.contextMenu.min.css') ?>">
	    <link rel="stylesheet" type="text/css" href="<?= asset('/vendors/css/extensions/jquery.rateyo.min.css') ?>">
	    <link rel="stylesheet" type="text/css" href="<?= asset('/vendors/css/extensions/jstree.min.css') ?>">
	    <link rel="stylesheet" type="text/css" href="<?= asset('/vendors/css/extensions/nouislider.min.css') ?>">
	    <link rel="stylesheet" type="text/css" href="<?= asset('/vendors/css/extensions/plyr.min.css') ?>">
	    <link rel="stylesheet" type="text/css" href="<?= asset('/vendors/css/extensions/shepherd.min.css') ?>">
	    <link rel="stylesheet" type="text/css" href="<?= asset('/vendors/css/extensions/sweetalert2.min.css') ?>">
	    <link rel="stylesheet" type="text/css" href="<?= asset('/vendors/css/extensions/swiper.min.css') ?>">
	    <link rel="stylesheet" type="text/css" href="<?= asset('/vendors/css/extensions/tether-theme-arrows.css') ?>">
	    <link rel="stylesheet" type="text/css" href="<?= asset('/vendors/css/extensions/tether.min.css') ?>">
	    <link rel="stylesheet" type="text/css" href="<?= asset('/vendors/css/extensions/toastr.min.css') ?>">
	    <link rel="stylesheet" type="text/css" href="<?= asset('/vendors/css/file-uploaders/dropzone.min.css') ?>">
	    <link rel="stylesheet" type="text/css" href="<?= asset('/vendors/css/forms/select/select2.min.css') ?>">
	    <link rel="stylesheet" type="text/css" href="<?= asset('/vendors/css/forms/spinner/jquery.bootstrap-touchspin.css') ?>">
	    <link rel="stylesheet" type="text/css" href="<?= asset('/vendors/css/forms/wizard/bs-stepper.min.css') ?>">
	    <link rel="stylesheet" type="text/css" href="<?= asset('/vendors/css/maps/leaflet.min.css') ?>">
	    <link rel="stylesheet" type="text/css" href="<?= asset('/vendors/css/pickers/flatpickr/flatpickr.min.css') ?>">
	    <link rel="stylesheet" type="text/css" href="<?= asset('/vendors/css/pickers/pickadate/pickadate.css') ?>">
	    <link rel="stylesheet" type="text/css" href="<?= asset('/vendors/css/tables/datatable/buttons.bootstrap4.min.css') ?>">
	    <link rel="stylesheet" type="text/css" href="<?= asset('/vendors/css/tables/datatable/dataTables.bootstrap4.min.css') ?>">
	    <link rel="stylesheet" type="text/css" href="<?= asset('/vendors/css/tables/datatable/datatables.min.css') ?>">
	    <link rel="stylesheet" type="text/css" href="<?= asset('/vendors/css/tables/datatable/extensions/dataTables.checkboxes.css') ?>">
	    <link rel="stylesheet" type="text/css" href="<?= asset('/vendors/css/tables/datatable/responsive.bootstrap.min.css') ?>">
	    <link rel="stylesheet" type="text/css" href="<?= asset('/vendors/css/tables/datatable/responsive.bootstrap4.min.css') ?>">
	    <link rel="stylesheet" type="text/css" href="<?= asset('/vendors/css/tables/datatable/rowGroup.bootstrap4.min.css') ?>">
	    <link rel="stylesheet" type="text/css" href="<?= asset('/vendors/css/tables/datatable/rowGroup.bootstrap4.min.css') ?>">
        <link rel="stylesheet" type="text/css" href="<?= asset('/vendors/css/doku.css') ?>">
        <link rel="stylesheet" type="text/css" href="<?= asset('/vendors/css/prism.css') ?>">
        <link rel="stylesheet" type="text/css" href="<?= asset('/vendors/css/popup.css') ?>">
        <script src="https://www.google.com/recaptcha/api.js" async defer></script>
	    <!-- BEGIN: Theme CSS-->
	    <link rel="stylesheet" type="text/css" href="<?= asset('/css/bootstrap.min.css') ?>">
	    <link rel="stylesheet" type="text/css" href="<?= asset('/css/nowcss.css') ?>">
	    <link rel="stylesheet" type="text/css" href="<?= asset('/css/bootstrap-extended.min.css') ?>">
	    <link rel="stylesheet" type="text/css" href="<?= asset('/css/colors.min.css') ?>">
	    <link rel="stylesheet" type="text/css" href="<?= asset('/css/components.min.css') ?>">
	    <link rel="stylesheet" type="text/css" href="<?= asset('/css/themes/dark-layout.min.css') ?>">
	    <link rel="stylesheet" type="text/css" href="<?= asset('/css/themes/bordered-layout.min.css') ?>">
	    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/MaterialDesign-Webfont/4.7.95/css/materialdesignicons.min.css">
	    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/flag-icon-css/3.5.0/css/flag-icon.min.css">
	    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.0/css/all.min.css">

	    <!-- BEGIN: Page CSS-->
	    <link rel="stylesheet" type="text/css" href="<?= asset('/css/core/menu/menu-types/vertical-menu.min.css') ?>">
	    <link rel="stylesheet" type="text/css" href="<?= asset('/css/pages/app-invoice.min.css') ?>">
	    <link rel="stylesheet" type="text/css" href="<?= asset('/css/pages/app-file-manager.min.css') ?>">
	    <link rel="stylesheet" type="text/css" href="<?= asset('/css/pages/app-invoice-list.min.css') ?>">
	    <link rel="stylesheet" type="text/css" href="<?= asset('/css/pages/page-pricing.min.css') ?>">
	    
	    <link rel="stylesheet" type="text/css" href="<?= asset('/css/plugins/charts/chart-apex.min.css') ?>">
	    <link rel="stylesheet" type="text/css" href="<?= asset('/css/pages/dashboard-ecommerce.min.css') ?>">
	    <link rel="stylesheet" type="text/css" href="<?= asset('/css/plugins/forms/pickers/form-flat-pickr.min.css') ?>">
	    <link rel="stylesheet" type="text/css" href="<?= asset('/css/plugins/extensions/ext-component-tree.min.css') ?>">
	    <link rel="stylesheet" type="text/css" href="<?= asset('/css/plugins/extensions/ext-component-toastr.min.css') ?>">
	    <link href="https://cdn.materialdesignicons.com/5.3.45/css/materialdesignicons.min.css" rel="stylesheet">
	    <link href="https://cdn.jsdelivr.net/npm/remixicon@2.2.0/fonts/remixicon.css" rel="stylesheet">
            <link href="https://cdn.jsdelivr.net/gh/lykmapipo/themify-icons@0.1.2/css/themify-icons.css" rel="stylesheet">
            
                <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/OwlCarousel2/2.3.4/assets/owl.carousel.min.css">
    <style>
        .item .metode img {
            border-radius: 12px;
        }
        .item .metode {
            box-shadow: 0 4px 6px -1px rgb(0 0 0 / 10%), 0 2px 4px -1px rgb(0 0 0 / 6%) !important;
        }
        .metode-top, .metode-bottom {
            padding: 10px;
        }
    </style>    
            
	    
	    <!-- BEGIN: Custom CSS & JS -->
	    <script src="https://code.jquery.com/jquery-3.5.1.min.js"></script>
	    <script src="<?= asset('/js/scripts/inspect.js');?>"></script>
	    <script src="https://cdnjs.cloudflare.com/ajax/libs/clipboard.js/2.0.4/clipboard.min.js"></script>
	   
	</head>
	<body class="vertical-layout vertical-menu-modern" data-open="click" data-menu="vertical-menu-modern" data-col="content-right-siderbar">
		<nav class="header-navbar navbar navbar-expand-lg navbar navbar-with-menu floating-nav navbar-light navbar-shadow">
			<div class="navbar-container d-flex content">
				<div class="bookmark-wrapper d-flex align-items-center">
					<ul class="nav navbar-nav d-xl-none">
						<li class="nav-item">
							<a class="nav-link menu-toggle " href="javascript:void(0);">
								<i class="ficon" data-feather="menu"></i>
							</a>
						</li>
					</ul>
				</div>
				<ul class="nav navbar-nav align-items-center ml-auto mr-1">
				    <li class="nav-item">
					    <h4 style="margin-top:7px;color:#7367F0;"><?= config('web', 'title_web') ?></h4>
					</li>
				</ul>
				<ul class="nav navbar-nav align-items-center ml-auto mr-1">
		                <li class="nav-item dropdown dropdown-language"><a class="nav-link dropdown-toggle" id="dropdown-flag" href="javascript:void(0);" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false"><i class="flag-icon flag-icon-id"></i><span class="selected-language"> Indonesia</span></a>
                    <div class="dropdown-menu dropdown-menu-right" aria-labelledby="dropdown-flag"><a class="dropdown-item" href="javascript:void(0);" data-language="id"><i class="flag-icon flag-icon-id"></i>  Indonesia</a><a class="dropdown-item" href="javascript:void(0);" data-language="us"><i class="flag-icon flag-icon-us"></i> English ( Coming Soon )</a></div>
                </li>
				    <li class="nav-item mr-1">
				        <div class="form-check float-start form-switch">
                            <label class="form-check-label" for="lightSwitch">
                            </label>
                            <input class="form-check-input" type="checkbox" id="lightSwitch">
                        </div>
	                </li>
	                <li class="nav-item dropdown dropdown-user">
						<a class="nav-link dropdown-toggle dropdown-user-link" id="dropdown-user" href="javascript:void(0);" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">
	                            <i class="ficon" data-feather="search"></i>
						</a>
						<div class="dropdown-menu dropdown-menu-right p-1" height="340" aria-labelledby="dropdown-user">
                            <form action="<?= base_url('/id/search')?>" method="get">
                                <input class="form-control" name="games" placeholder="Cari Games Kamu...">
                            </form>
						</div>
					</li>
                </ul>
			</div>
		</nav>
		
		<div class="main-menu menu-fixed menu-light menu-accordion menu-shadow" data-scroll-to-active="true">
			<div class="navbar-header">
				<ul class="nav navbar-nav flex-row">
					<li class="nav-item me-auto">
                <a class="navbar-brand" href="<?= base_url();?>">
                    <span class="brand-logo">
                            <svg viewbox="0 0 139 95" version="1.1" xmlns="http://www.w3.org/2000/svg" xmlns:xlink="http://www.w3.org/1999/xlink" height="24">
                                <defs>
                                    <lineargradient id="linearGradient-1" x1="100%" y1="10.5120544%" x2="50%" y2="89.4879456%">
                                        <stop stop-color="#000000" offset="0%"></stop>
                                        <stop stop-color="#FFFFFF" offset="100%"></stop>
                                    </lineargradient>
                                    <lineargradient id="linearGradient-2" x1="64.0437835%" y1="46.3276743%" x2="37.373316%" y2="100%">
                                        <stop stop-color="#EEEEEE" stop-opacity="0" offset="0%"></stop>
                                        <stop stop-color="#FFFFFF" offset="100%"></stop>
                                    </lineargradient>
                                </defs>
                                <g id="Page-1" stroke="none" stroke-width="1" fill="none" fill-rule="evenodd">
                                    <g id="Artboard" transform="translate(-400.000000, -178.000000)">
                                        <g id="Group" transform="translate(400.000000, 178.000000)">
                                            <path class="text-primary" id="Path" d="M-5.68434189e-14,2.84217094e-14 L39.1816085,2.84217094e-14 L69.3453773,32.2519224 L101.428699,2.84217094e-14 L138.784583,2.84217094e-14 L138.784199,29.8015838 C137.958931,37.3510206 135.784352,42.5567762 132.260463,45.4188507 C128.736573,48.2809251 112.33867,64.5239941 83.0667527,94.1480575 L56.2750821,94.1480575 L6.71554594,44.4188507 C2.46876683,39.9813776 0.345377275,35.1089553 0.345377275,29.8015838 C0.345377275,24.4942122 0.230251516,14.560351 -5.68434189e-14,2.84217094e-14 Z" style="fill:currentColor"></path>
                                            <path id="Path1" d="M69.3453773,32.2519224 L101.428699,1.42108547e-14 L138.784583,1.42108547e-14 L138.784199,29.8015838 C137.958931,37.3510206 135.784352,42.5567762 132.260463,45.4188507 C128.736573,48.2809251 112.33867,64.5239941 83.0667527,94.1480575 L56.2750821,94.1480575 L32.8435758,70.5039241 L69.3453773,32.2519224 Z" fill="url(#linearGradient-1)" opacity="0.2"></path>
                                            <polygon id="Path-2" fill="#000000" opacity="0.049999997" points="69.3922914 32.4202615 32.8435758 70.5039241 54.0490008 16.1851325"></polygon>
                                            <polygon id="Path-21" fill="#000000" opacity="0.099999994" points="69.3922914 32.4202615 32.8435758 70.5039241 58.3683556 20.7402338"></polygon>
                                            <polygon id="Path-3" fill="url(#linearGradient-2)" opacity="0.099999994" points="101.428699 0 83.0667527 94.1480575 130.378721 47.0740288"></polygon>
                                        </g>
                                    </g>
                                </g>
                            </svg></span>
                    <h5 class="brand-text"><?= config('web','title_web');?></h5>
                </a>
            </li>
	                <li class="nav-item nav-toggle ml-1">
	                    <a class="nav-link modern-nav-toggle pr-0" style="margin-top:27px;" data-toggle="collapse">
	                        <i style="color:##0d47a1;" class="d-block d-xl-none toggle-icon font-medium-4" data-feather="x"></i>
	                        <i style="color:##0d47a1;" class="d-none d-xl-block collapse-toggle-icon font-medium-4" data-feather="disc"></i>
	                    </a>
	                </li>
	                
                </ul>
			</div>

			<div class="shadow-bottom"></div>

			<div class="main-menu-content">
				<ul class="navigation navigation-main" id="main-menu-navigation" data-menu="menu-navigation">
					<li class=" navigation-header">
					 <span>Dashboard</span>
						<i data-feather="more-horizontal"></i>
					</li>
					<?php if ($_SESSION['user']['level'] == 'Admin') : ?>
					<li class="nav-item <?= (uri() == '/admin') ? 'active':'' ?>">
						<a class="d-flex align-items-center" href="<?= base_url('/admin') ?>">
							<i data-feather="check-circle"></i>
							<span class="menu-title text-truncate" data-i18n="Admin">Admin Akses</span>
						</a>
					</li>
					<?php endif; ?>
					<li class="nav-item <?= (uri() == '/id') ? 'active':'' ?>">
						<a class="d-flex align-items-center" href="<?= base_url('/id') ?>">
							<i data-feather="home"></i>
							<span class="menu-title text-truncate" data-i18n="Home">Home</span>
						</a>
					</li>
					<li class="nav-item <?= (uri() == '/id/check') ? 'active':'' ?>">
						<a class="d-flex align-items-center" href="<?= base_url('/id/check') ?>">
							<i data-feather="search"></i>
							<span class="menu-title text-truncate" data-i18n="Check">Check Invoice</span>
						</a>
					</li>
					  <li class="nav-item <?= (uri() == '/page/pricelist') ? 'active':'' ?>">
						<a class="d-flex align-items-center" href="<?= base_url('/page/pricelist') ?>">
							<i data-feather="tag"></i>
							<span class="menu-title text-truncate" data-i18n="Daftar Harga">Daftar Harga</span>
						</a>
					</li>
					<li class="nav-item <?= (uri() == '/page/api') ? 'active':'' ?>">
						<a class="d-flex align-items-center" href="<?= base_url('/page/api') ?>">
							<i data-feather="terminal"></i>
							<span class="menu-title text-truncate" data-i18n="Daftar Harga">Api Dokumentasi</span>
						</a>
					</li>
					<li class="nav-item <?= (uri() == '/account/history') ? 'sidebar-group-active':'' ?>">
						<a class="d-flex align-items-center" href="javascript:;">
							<i class="fas fa-calculator"></i>
							<span class="menu-title text-truncate">Kalkulator ML</span>
						</a>
						<ul class="menu-content">
						    <li class="nav-item <?= (uri() == '/page/kalkulator/hitungwr') ? 'active':'' ?>">
							    <a class="d-flex align-items-center" href="<?= base_url() ?>page/kalkulator/hitungwr">
							        <i data-feather="circle"></i>
							        <span class="menu-title"> Hitung WR ML</span>
							      </a>
							</li>
							<li class="nav-item <?= (uri() == '/page/kalkulator/hitungpointmw') ? 'active':'' ?>">
							    <a class="d-flex align-items-center" href="<?= base_url() ?>page/kalkulator/hitungpointmw">
							        <i data-feather="circle"></i>
							        <span class="menu-title"> HP Magic Wheel</span>
							      </a>
							</li>
							<li class="nav-item <?= (uri() == '/page/kalkulator/hitungpointzodiac') ? 'active':'' ?>">
							    <a class="d-flex align-items-center" href="<?= base_url() ?>page/kalkulator/hitungpointzodiac">
							        <i data-feather="circle"></i>
							        <span class="menu-title"> HP Zodiac</span>
							    </a>
							</li>
						</ul>
					</li>		
					<?php if($_SESSION['user']['level'] == 'Member' || $_SESSION['user']['level'] == 'Reseller' || $_SESSION['user']['level'] == 'Vip' || $_SESSION['user']['level'] == 'Admin'):?>
					<li class=" navigation-header">
						<span>MEMBER PANEL</span>
					<li class="nav-item <?= (uri() == '/account/history') ? 'sidebar-group-active':'' ?>">
						<a class="d-flex align-items-center" href="javascript:;">
							<i data-feather="user"></i>
							<span class="menu-title text-truncate">Profile</span>
						</a>
						<ul class="menu-content">
						    <li class="nav-item <?= (uri() == '/account/profile') ? 'active':'' ?>">
							    <a class="d-flex align-items-center" href="<?= base_url() ?>account/profile">
							        <i data-feather="circle"></i>
							        <span class="menu-title">Account</span>
							      </a>
							</li>
							<li class="nav-item <?= (uri() == '/account/upgrade-level') ? 'active':'' ?>">
							    <a class="d-flex align-items-center" href="<?= base_url() ?>account/upgrade-level">
							        <i data-feather="circle"></i>
							        <span class="menu-title">Upgrade Level</span>
							      </a>
							</li>
							<!--<li class="nav-item <?= (uri() == '/account/aktifitas_login') ? 'active':'' ?>">-->
							<!--    <a class="d-flex align-items-center" href="<?= base_url() ?>account/aktifitas_login">-->
							<!--        <i data-feather="circle"></i>-->
							<!--        <span class="menu-title">Aktivitas Login</span>-->
							<!--    </a>-->
							<!--</li>-->
						</ul>
					</li>
					<li class="nav-item <?= (uri() == '/account/deposit') ? 'active':'' ?>">
						<a class="d-flex align-items-center" href="<?= base_url('/account/deposit') ?>">
							 <i data-feather="dollar-sign"></i>
							<span class="menu-title text-truncate" data-i18n="Deposit">Deposit</span>
						</a>
					</li>
					<li class="nav-item <?= (uri() == '/account/history') ? 'sidebar-group-active':'' ?>">
						<a class="d-flex align-items-center" href="javascript:;">
							<i data-feather="clock"></i>
							<span class="menu-title text-truncate">Riwayat</span>
						</a>
						<ul class="menu-content">
						    <li class="nav-item <?= (uri() == '/account/history/transaksi') ? 'active':'' ?>">
							    <a class="d-flex align-items-center" href="<?= base_url() ?>account/history/transaksi">
							        <i data-feather="circle"></i>
							        <span class="menu-title">Riwayat Transaksi</span>
							      </a>
							</li>
							<li class="nav-item <?= (uri() == '/account/deposit/riwayat') ? 'active':'' ?>">
							    <a class="d-flex align-items-center" href="<?= base_url() ?>account/deposit/riwayat">
							        <i data-feather="circle"></i>
							        <span class="menu-title">Riwayat Deposit</span>
							      </a>
							</li>
							<!--<li class="nav-item <?= (uri() == '/account/history/deposit') ? 'active':'' ?>">-->
							<!--    <a class="d-flex align-items-center" href="<?= base_url() ?>account/history/balance">-->
							<!--        <i data-feather="circle"></i>-->
							<!--        <span class="menu-title">Riwayat Saldo</span>-->
							<!--    </a>-->
							<!--</li>-->
						</ul>
					</li>
					<li class="nav-item <?= (uri() == '/auth/logout') ? 'active':'' ?>">
						<a class="d-flex align-items-center" href="<?= base_url('/auth/logout') ?>">
							 <i data-feather="power"></i>
							<span class="menu-title text-truncate" data-i18n="logout">Logout</span>
						</a>
					</li>
					<?php else: ?>
					<li class=" navigation-header">
						<span>Pusat Bantuan</span>
					<!--<li class="nav-item <?= (uri() == '/page/mitra') ? 'active':'' ?>">-->
					<!--	<a class="d-flex align-items-center" href="<?= base_url('/page/terms') ?>">-->
					<!--		<i data-feather="info"></i>-->
					<!--		<span class="menu-title text-truncate" data-i18n="Faq">Ketentuan Layanan</span>-->
					<!--	</a>-->
					<!--</li>-->
					<li class="nav-item <?= (uri() == '/page/faq') ? 'active':'' ?>">
						<a class="d-flex align-items-center" href="<?= base_url('/page/faq') ?>">
							<i data-feather="help-circle"></i>
							<span class="menu-title text-truncate" data-i18n="Faq">FAQ</span>
						</a>
					</li>
					<li class="nav-item <?= (uri() == '/page/contact_us') ? 'active':'' ?>">
						<a class="d-flex align-items-center" href="<?= base_url('/page/contact_us') ?>">
							<i data-feather="headphones"></i>
							<span class="menu-title text-truncate" data-i18n="Contact Us">Kontak Kami</span>
						</a>
					</li>
					<!--<li class="nav-item <?= (uri() == '/page/caraorder') ? 'active':'' ?>">-->
					<!--	<a class="d-flex align-items-center" href="<?= base_url('/page/caraorder') ?>">-->
					<!--		<i data-feather="shopping-cart"></i>-->
					<!--		<span class="menu-title text-truncate" data-i18n="Contact Us">Cara Pembelian</span>-->
					<!--	</a>-->
					<!--</li>-->
					<li class="nav-item <?= (uri() == '/auth/login') ? 'active':'' ?>">
						<a class="d-flex align-items-center" href="<?= base_url('/auth/login') ?>">
							<i data-feather="log-in"></i>
							<span class="menu-title text-truncate" data-i18n="login">Login</span>
						</a>
					</li>
					</li>
					</li>
					<?endif?>
				</ul>
			</div>
		</div>

		<div class="app-content content ">
			<div class="content-overlay"></div>
        	<div class="header-navbar-shadow"></div>
        	<div class="content-wrapper">
        		<div class="content-header row"></div>
        		<div class="content-body">
        			<?php if (isset($_SESSION['alert']) && $alert = $_SESSION['alert']) { ?>
        			<div class="row justify-content-center">
                        <div class="col-12">
                        	<div class="alert alert-<?= $alert[0] ?>" role="alert">
                        		<h4 class="alert-heading"><?= $alert[1] ?></h4>
                        		<div class="alert-body"><?= $alert[2] ?></div>
                        	</div>
                        </div>
					</div>
					<?php unset($_SESSION['alert']); } ?>