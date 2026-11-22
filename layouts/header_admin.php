<?php defined("BASEPATH") or exit("No direct script access allowed."); ?>
<?php $start_time = microtime(TRUE); if (isset($_SESSION['user'])) {
	$check_notifications = $db->query("SELECT * FROM user_notifications WHERE username = '{$_SESSION['user']['username']}' ORDER BY created_at DESC LIMIT 4");
} 

$fo_admin = true;

function level($s) {
    if ($s === "Admin") {
        return 'Admin <i class="mdi mdi-checkbox-multiple-marked-circle text-success"></i> ';
    } else if ($s === "Reseller") {
        return 'Reseller <i class="mdi mdi-checkbox-multiple-marked-circle text-success"></i> ';
    } else if ($s === "Member") {
        return 'Member <i class="mdi mdi-checkbox-multiple-marked-circle text-success"></i> ';
    }else if ($s === "Vip"){
        return 'Vip <i class="mdi mdi-checkbox-multiple-marked-circle text-success"></i> ';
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

	    <!-- BEGIN: Theme CSS-->
	    <link rel="stylesheet" type="text/css" href="<?= asset('/css/bootstrap.min.css') ?>">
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
	    <link rel="stylesheet" type="text/css" href="<?= asset('/css/nowcss.css') ?>">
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
	    
	    <!-- BEGIN: Custom CSS & JS -->
	    <script src="https://code.jquery.com/jquery-3.5.1.min.js"></script>
	    <script src="<?= asset('/js/scripts/inspect.js');?>"></script>
	    <script src="https://cdnjs.cloudflare.com/ajax/libs/clipboard.js/2.0.4/clipboard.min.js"></script>
	</head>
	<body class="vertical-layout vertical-menu-modern  navbar-floating footer-static" data-open="click" data-menu="vertical-menu-modern" data-col="content-right-sidebar">
        <nav class="header-navbar navbar-expand-lg navbar navbar-with-menu floating-nav navbar-light navbar-shadow">
            <div class="navbar-container d-flex content">
				<div class="bookmark-wrapper d-flex align-items-center">
					<ul class="nav navbar-nav d-xl-none">
						<li class="nav-item">
							<a class="nav-link menu-toggle" href="javascript:void(0);">
								<i class="ficon" data-feather="align-left"></i>
							</a>
						</li>
					</ul>
				</div>
				<ul class="nav navbar-nav align-items-center ml-auto">
					<?php if (isset($_SESSION['user'])) { ?>
					<li class="nav-item mr-1">
					    <div class="form-check float-start form-switch">
                            <label class="form-check-label" for="lightSwitch">
                            </label>
                            <input class="form-check-input" type="checkbox" id="lightSwitch">
                        </div>
					</li>
					<li class="nav-item dropdown dropdown-notification mr-25">
						<a class="nav-link" href="javascript:void(0);" data-toggle="dropdown"><i class="ficon" data-feather="bell"></i><span class="badge badge-pill badge-danger badge-glow badge-up"><?= mysqli_num_rows($check_notifications) ?></span></a>
						<ul class="dropdown-menu dropdown-menu-media dropdown-menu-right">
							<li class="dropdown-menu-header">
	                            <div class="dropdown-header d-flex">
	                                <h4 class="notification-title mb-0 mr-auto">Notifikasi</h4>
	                                <div class="badge badge-pill badge-light-primary"><?= mysqli_num_rows($check_notifications) ?> Baru</div>
	                            </div>
	                        </li>
	                        <li class="scrollable-container media-list">
		                        <?php while ($data_notification = $check_notifications->fetch_assoc()) { ?>
		                        <a class="d-flex" href="javascript:void(0)">
                                    <div class="media d-flex align-items-start">
                                        <div class="media-left">
                                            <div class="avatar bg-light-success">
                                                <div class="avatar-content"><i class="fas fa-bell"></i></div>
                                            </div>
                                        </div>
                                        <div class="media-body">
                                            <p class="media-heading">
                                                <span class="font-weight-bolder"><?= $data_notification['title'] ?></span>
                                                <small class="float-right"><?= time_elapsed_string($data_notification['created_at']) ?></small>
                                            </p>
                                            <small class="notification-text"><?= $data_notification['message'] ?></small>
                                        </div>
                                    </div>
                                </a>
		                        <?php } ?>
		                    </li>
		                    <li class="dropdown-menu-footer"><a class="btn btn-primary btn-block" href="<?= base_url('/account/aktifitas_login') ?>">Tampilkan Semua</a></li>
						</ul>
					</li>
					<li class="nav-item dropdown dropdown-user">
						<a class="nav-link dropdown-toggle dropdown-user-link" id="dropdown-user" href="javascript:void(0);" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">
							<div class="user-nav d-sm-flex d-none">
	                            <span class="user-name font-weight-bolder limited-text" style="white-space:nowrap;overflow:hidden;text-overflow:ellipsis;max-width:8ch;"><?= $_SESSION['user']['username'] ?></span>
	                            <span class="user-status"><?= level(e($_SESSION['user']['level'])) ?></span>
	                        </div>
	                        <span class="avatar">
	                            <img class="round" src="/assets/icons/user.png" alt="avatar" height="40" width="40">
	                        </span>
						</a>
						<div class="dropdown-menu dropdown-menu-right" aria-labelledby="dropdown-user">
	                        <div class="dropdown-divider"></div>
                            <a class="dropdown-item" href="<?= base_url('/account/profile') ?>">
	                            <i class="mr-50" data-feather="users"></i> Profile
	                        </a>
	                        <a class="dropdown-item" href="<?= base_url('/auth/logout') ?>">
	                            <i class="mr-50" data-feather="power"></i> Keluar
	                        </a>
						</div>
					</li>
					<?php } ?>
				</ul>
    		</div>
		</nav>

		<div class="main-menu menu-fixed menu-light menu-accordion menu-shadow" data-scroll-to-active="true">
			<div class="navbar-header">
				<ul class="nav navbar-nav flex-row">
					<li class="nav-item me-auto">
                        <a class="navbar-brand" href="<?= base_url();?>">
                            <span class="brand-logo">
                                <img class="app-logo app-logo-3" style="border-radius:50%;">
                            </span>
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
						<span>      </span>
						<i data-feather="more-horizontal"></i>
					</li>
					<li class="nav-item <?= (uri() == '/id') ? 'active':'' ?>">
						<a class="d-flex align-items-center rounded-pill" href="<?= base_url() ?>/">
							<i data-feather="home"></i>
							<span class="menu-title text-truncate">Dashboard</span>
						</a>
					</li>
					<li class=" navigation-header">
						<span>Menu Admin</span>
					<li class="nav-item mb-1 <?= (uri() == '/admin/') ? 'active':'' ?>">
						<a class="d-flex align-items-center rounded-pill" href="<?= base_url() ?>admin/">
							<i data-feather="award"></i>
							<span class="menu-title text-truncate">Admin Dashboard</span>
						</a>
					</li>
					<li class="nav-item mb-1 <?= (uri() == '/admin/setting') ? 'sidebar-group-active':'' ?>">
						<a class="d-flex align-items-center rounded-pill" href="javascript:;">
							<i data-feather="settings"></i>
							<span class="menu-title text-truncate">Setting</span>
						</a>
						<ul class="menu-content">
						    <li class="nav-item <?= (uri() == '/admin/setting/') ? 'active':'' ?>">
							    <a class="d-flex align-items-center rounded-pill" href="<?= base_url() ?>admin/setting/">
							        <i data-feather="bookmark"></i>
							        <span class="menu-title">Website</span>
							    </a>
							</li>
						    <li class="nav-item <?= (uri() == '/admin/setting/provider') ? 'active':'' ?>">
							    <a class="d-flex align-items-center rounded-pill" href="<?= base_url() ?>admin/setting/provider">
							        <i data-feather="server"></i>
							        <span class="menu-title">Provider</span>
							    </a>
							</li>
							<li class="nav-item <?= (uri() == '/admin/setting/payment') ? 'active':'' ?>">
							    <a class="d-flex align-items-center rounded-pill" href="<?= base_url() ?>admin/setting/payment">
							        <i data-feather="server"></i>
							        <span class="menu-title">Payment</span>
							    </a>
							</li>
							<li class="nav-item <?= (uri() == '/admin/setting/whatsapp') ? 'active':'' ?>">
							    <a class="d-flex align-items-center rounded-pill" href="<?= base_url() ?>admin/setting/whatsapp">
							        <i data-feather="smartphone"></i>
							        <span class="menu-title">WhatsApp</span>
							    </a>
							</li>
							<li class="nav-item <?= (uri() == '/admin/setting/checkid') ? 'active':'' ?>">
							    <a class="d-flex align-items-center rounded-pill" href="<?= base_url() ?>admin/setting/checkid">
							        <i data-feather="smartphone"></i>
							        <span class="menu-title">Cek Nick</span>
							    </a>
							</li>
						    
						</ul>
					</li>
					<!--<li class="nav-item mb-1 <?= (uri() == '/admin/mutasi/') ? 'sidebar-group-active':'' ?>">-->
					<!--	<a class="d-flex align-items-center rounded-pill" href="javascript:;">-->
					<!--		<i data-feather="credit-card"></i>-->
					<!--		<span class="menu-title text-truncate">Mutasi</span>-->
					<!--	</a>-->
					<!--	<ul class="menu-content">-->
					<!--	    <li class="nav-item <?= (uri() == '/admin/mutasi/account') ? 'active':'' ?>">-->
					<!--		    <a class="d-flex align-items-center rounded-pill" href="<?= base_url() ?>admin/mutasi/account">-->
					<!--		        <i data-feather="circle"></i>-->
					<!--		        <span class="menu-title">Account</span>-->
					<!--		      </a>-->
					<!--		</li>-->
					<!--		<li class="nav-item <?= (uri() == '/admin/mutasi/') ? 'active':'' ?>">-->
					<!--		    <a class="d-flex align-items-center rounded-pill" href="<?= base_url() ?>admin/mutasi/">-->
					<!--		        <i data-feather="circle"></i>-->
					<!--		        <span class="menu-title">Riwayat Mutasi</span>-->
					<!--		    </a>-->
					<!--		</li>-->
					<!--	</ul>-->
					<!--	</li>-->
					<li class="nav-item mb-1<?= (uri() == '/admin/guest/') ? 'sidebar-group-active':'' ?>">
						<a class="d-flex align-items-center rounded-pill" href="javascript:;">
							<i data-feather="tag"></i>
							<span class="menu-title text-truncate">Produk</span>
						</a>
						<ul class="menu-content">
						    <li class="nav-item <?= (uri() == '/admin/guest/harga') ? 'active':'' ?>">
							    <a class="d-flex align-items-center rounded-pill" href="<?= base_url() ?>admin/guest/harga">
							        <i data-feather="circle"></i>
							        <span class="menu-title">Kelola Harga</span>
							      </a>
							</li>
							<li class="nav-item <?= (uri() == '/admin/guest/product/') ? 'active':'' ?>">
							    <a class="d-flex align-items-center rounded-pill" href="<?= base_url() ?>admin/guest/product/">
							        <i data-feather="circle"></i>
							        <span class="menu-title">Kelola Produk</span>
							    </a>
							</li>
							<li class="nav-item <?= (uri() == '/admin/guest/layanan') ? 'active':'' ?>">
							    <a class="d-flex align-items-center rounded-pill" href="<?= base_url() ?>admin/guest/layanan">
							        <i data-feather="circle"></i>
							        <span class="menu-title">Kelola Layanan</span>
							    </a>
							</li>
						</ul>
						</li>
						<li class="nav-item <?= (uri() == '/admin/setting/input') ? 'active':'' ?>">
						    <a class="d-flex align-items-center rounded-pill" href="<?= base_url() ?>admin/setting/input">
						    	<i data-feather="file-text"></i>
						    	<span class="menu-title text-truncate">Form Input</span>
						    </a>
				    	</li>
						<li class="nav-item <?= (uri() == '/admin/guest/metode') ? 'active':'' ?>">
						  <a class="d-flex align-items-center rounded-pill" href="<?= base_url('/admin/guest/metode') ?>">
							<i data-feather="credit-card"></i>
							<span class="menu-title text-truncate">Metode Pembayaran</span>
						   </a>
					   </li>
					   <li class="nav-item <?= (uri() == '/admin/guest/transaksi.php') ? 'active':'' ?>">
						  <a class="d-flex align-items-center rounded-pill" href="<?= base_url('/admin/guest/transaksi.php') ?>">
							<i data-feather="shopping-cart"></i>
							<span class="menu-title text-truncate">Kelola Transaksi</span>
						   </a>
					   </li>
					   <li class="nav-item <?= (uri() == '/admin/user') ? 'active':'' ?>">
						  <a class="d-flex align-items-center rounded-pill" href="<?= base_url('/admin/user') ?>">
							<i data-feather="users"></i>
							<span class="menu-title text-truncate">Kelola Users</span>
						   </a>
					   </li>
					   <li class="nav-item <?= (uri() == '/admin/user/deposit') ? 'active':'' ?>">
						  <a class="d-flex align-items-center rounded-pill" href="<?= base_url('/admin/user/deposit') ?>">
							<i data-feather="dollar-sign"></i>
							<span class="menu-title text-truncate">Kelola Deposit</span>
						   </a>
					   </li>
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
