<?php defined("BASEPATH") or exit("No direct script access allowed."); ?>
        		</div>
        	</div>
	</div>
<!--- <div class="footer__clip-path pt-3"> ---!>
</div>
<footer class="footer mt-auto shadow-lg" style="background:#7367F0;">
        <div class="container mt-1">
            <div class="row">
                <div class="col-md-4">
                                            <img src="<?= opt_get('aWNvbi13ZWI=') ?>" alt="LOGO" style="float:left;height:60px;border-radius:50%; " class="bi me-2 mr-1">
                                        <h4 class="text-uppercase mt-2  text-white" style="margin:0"><b><?= config('web','title_web');?></b><span style="background:#fff;width: 60px;height: 5px;border-radius: 10px;"></span></h4>
                    <div class=" text-white">
                        <p><?= config('web','description');?></p>
                    </div>
                </div>
                <div class="col-md-4 col-12">
                    <h5 class="mt-2 text-white"><b>Menu</b></h5>
                    <span class="d-block mb-1" style="background:#fff;width: 60px;height: 5px;border-radius: 10px;"></span>
                    <div>
                        <ul class="nav flex-column">
                                                            <li class="nav-item">
                                    <a href="/" class="nav-link text-white active">
                                        <i class="fas fa-angle-double-right text-yellow"></i>
                                        Home
                                    </a>
                                </li>
                                                            <li class="nav-item">
                                    <a href="/page/pricelist" class="nav-link text-white ">
                                        <i class="fas fa-angle-double-right text-yellow"></i>
                                        Price List
                                    </a>
                                </li>
                                                            <li class="nav-item">
                                    <a href="/page/kalkulator/hitungwr" class="nav-link text-white ">
                                        <i class="fas fa-angle-double-right text-yellow"></i>
                                        Hitung Winrate ML
                                    </a>
                                </li>
                                                            <li class="nav-item">
                                    <a href="/page/kalkulator/hitungpointmw" class="nav-link text-white ">
                                        <i class="fas fa-angle-double-right text-yellow"></i>
                                         Hitung Point Magic Wheel
                                    </a>
                                </li>
                                                            <li class="nav-item">
                                    <a href="/page/kalkulator/hitungpointzodiac" class="nav-link text-white ">
                                        <i class="fas fa-angle-double-right text-yellow"></i>
                                         Hitung Point Zodiac
                                    </a>
                                </li>
                                <a href="https://codeidn.com" class="nav-link text-white ">
                                        <i class="fas fa-angle-double-right text-yellow"></i>
                                         Buat Web
                                    </a>
                                </li>
                                                    </ul>
                    </div>
                </div>
                <div class="col-md-4 col-12">
                    <h5 class="mt-2 text-white"><b>Game Lainnya</b></h5>
                    <span class="d-block mb-1" style="background:#fff;width: 60px;height: 5px;border-radius: 10px;"></span>
                    <div>
                        <ul class="nav">
                            <?php $dataaaa = $db->query("SELECT * FROM games_guest ORDER BY rand() LIMIT 6");
                                              while($anjay = $dataaaa->fetch_assoc()):?>
                                        <li class="nav-item">
                                              <a class="nav-link" href="<?= base_url('/id/product/'.$anjay['slug']);?>"><img src="<?= base_url('/assets/games/'.$anjay['img']);?>" width="78" class="" style="border-radius: 10px; box-shadow: rgba(0, 0, 0, 0.19) 0px 10px 20px, rgba(0, 0, 0, 0.23) 0px 6px 6px;"></a>
                                        </li>
                                        <?php endwhile;?>
                        </ul>
                    </div>
                </div>
            </div>
        </div>        
        <div class="container-fluid text-center">
            <div class="row" id="footer-credit" style="background: #7367F0;">
                <div class="col">
                    <div class="container mt-2 mb-2 text-white">
                        <small>
                            Copyright © 2021 by <a href="https://codeidn.com" class="text-white"><?= config('web','title_web');?></a>
                            - <a href="/page/terms" class="text-white">Terms and
                                conditions</a>
                            - <a href="/page/terms" class="text-white">Privacy Policy</a>
                        </small>
                    </div>
                </div>
            </div>
        </div>                     
        <button class="btn btn-info btn-icon scroll-top waves-effect waves-light" type="button"><i data-feather="arrow-up"></i></button>
    </footer>
	<!-- BEGIN: Footer-->
		
	<!-- BEGIN: Vendor JS-->
        <script src="<?= asset('/vendors/js/vendors.min.js?v=1') ?>"></script>
        <script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/2.5.4/umd/popper.min.js"></script>
        <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.bundle.min.js"></script>

        <!-- BEGIN: Page Vendor JS-->
        <script src="<?= asset('/vendors/js/charts/apexcharts.min.js') ?>"></script>
        <script src="<?= asset('/vendors/js/extensions/tether.min.js') ?>"></script>
        <script src="<?= asset('/vendors/js/extensions/toastr.min.js') ?>"></script>
        <script src="<?= asset('/vendors/js/tables/datatable/jquery.dataTables.min.js') ?>"></script>
        <script src="<?= asset('/vendors/js/tables/datatable/datatables.bootstrap4.min.js') ?>"></script>
        <script src="<?= asset('/vendors/js/tables/datatable/dataTables.responsive.min.js') ?>"></script>
        <script src="<?= asset('/vendors/js/tables/datatable/responsive.bootstrap4.js') ?>"></script>
        <script src="<?= asset('/vendors/js/tables/datatable/datatables.checkboxes.min.js') ?>"></script>
        <script src="<?= asset('/vendors/js/tables/datatable/datatables.buttons.min.js') ?>"></script>
        <script src="<?= asset('/vendors/js/tables/datatable/jszip.min.js') ?>"></script>
        <script src="<?= asset('/vendors/js/tables/datatable/pdfmake.min.js') ?>"></script>
        <script src="<?= asset('/vendors/js/tables/datatable/vfs_fonts.js') ?>"></script>
        <script src="<?= asset('/vendors/js/tables/datatable/buttons.html5.min.js') ?>"></script>
        <script src="<?= asset('/vendors/js/tables/datatable/buttons.print.min.js') ?>"></script>
        <script src="<?= asset('/vendors/js/tables/datatable/dataTables.rowGroup.min.js') ?>"></script>
        <script src="<?= asset('/vendors/js/forms/select/select2.full.min.js') ?>"></script>        
        <script src="<?= asset('/vendors/js/doku.js') ?>"></script>
        <script src="<?= asset('/vendors/js/prism.js') ?>"></script>
        <script src="<?= asset('/vendors/js/apix.js') ?>"></script>
        <script src="<?= asset('/vendors/js/popup.js') ?>"></script>
        <script src="<?= asset('/vendors/js/gallery-init.js') ?>"></script>
        <script src="<?= asset('/vendors/js/modal-min.js') ?>"></script>
        <script src="<?= asset('/vendors/js/swiper.js') ?>"></script>
        <script src="<?= asset('/vendors/js/swiper.min.js') ?>"></script>
        <script src="<?= asset('/vendors/js/componens.js') ?>"></script>
        
        <!-- BEGIN: Customs -->
        <script src="https://cdnjs.cloudflare.com/ajax/libs/cleave.js/1.6.0/cleave.min.js"></script>
        <script src="https://cdnjs.cloudflare.com/ajax/libs/cleave.js/1.6.0/addons/cleave-phone.id.js"></script>
        <script src="https://cdnjs.cloudflare.com/ajax/libs/clipboard.js/2.0.4/clipboard.min.js"></script>
        <script src="https://cdnjs.cloudflare.com/ajax/libs/magnific-popup.js/1.1.0/jquery.magnific-popup.min.js"></script>
       
        <!-- BEGIN: Theme JS-->
        <script src="<?= asset('/js/core/app-menu.min.js') ?>"></script>
        <script src="<?= asset('/js/core/app.min.js') ?>"></script>
        <script src="<?= asset('/js/scripts/components/components-alerts.min.js') ?>"></script>
        <script src="<?= asset('/js/scripts/components/components-collapse.min.js') ?>"></script>
        <script src="<?= asset('/js/scripts/components/components-modals.min.js') ?>"></script>
        <script src="<?= asset('/js/scripts/customizer.min.js') ?>"></script>
        <script src="<?= asset('/js/scripts/select.js') ?>"></script> 
        <script src="<?= asset('/js/scripts/script.js') ?>"></script>
        <script src="<?= asset('/js/scripts/main.js') ?>"></script>
        
        <script>
            function salin(id) {
                var copyText = document.getElementById(id);
                copyText.select();
                copyText.setSelectionRange(0, 99999);
                navigator.clipboard.writeText(copyText.value);
            }
        </script>
	</body>
	
	<script type="text/javascript">
        var clipboard = new ClipboardJS('.copy');clipboard.on('success', function(e) {toastr.success("", "Copied to clipboard!");$('#sess-result').html('<div class="alert alert-success" role="alert"><h4 class="alert-heading">Success!</h4><div class="alert-body">Copied to clipboard!</div></div>');e.clearSelection(); });
        </script>
        
	<script>
	$(window).on('load', function() {if (feather) feather.replace({width: 14,height: 14});});
        </script>
       
         
          
       
</html> 