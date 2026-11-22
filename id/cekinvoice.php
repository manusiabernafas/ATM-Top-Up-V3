<?php
session_start();

$guest = true;
$invoice = false;

require_once '../mainconfig.php';

if (opt_get('Z3Vlc3Rfc3RhdHVz') == 'Off') {
    require '../404.html';
    die;
}

$order_id = '';

if (isset($_GET['invoice'])) {
    $order_id = addslashes(trim(htmlspecialchars(mysqli_real_escape_string($db, $_GET['invoice']))));
    
    $query_pembelian_guest = mysqli_query($db, "SELECT * FROM pembelian_guest WHERE order_id = '$order_id'");
    
    if (mysqli_num_rows($query_pembelian_guest) === 1) {
        
        $fetch_pembelian = mysqli_fetch_assoc($query_pembelian_guest);
        
        $invoice = true;
    } else {
        
        $query_pembelian_guest = mysqli_query($db, "SELECT * FROM pembelian_guest_smm WHERE order_id = '$order_id'");
        
        if (mysqli_num_rows($query_pembelian_guest) === 1) {
        
            $fetch_pembelian = mysqli_fetch_assoc($query_pembelian_guest);
            
            $invoice = true;
        } else {
            $_SESSION['alert'] = ['danger', 'Failed!', 'Nomor Invoice tidak ditemukan.'];
        }
    }
}
require_once '../layouts/header.php';
?>
<div class="row justify-content-center">
    <div class="col-md-7 col-12">
        <div class="alert p-1 alert-danger">
    <b>Note:</b> Untuk pembelian menggunakan saldo akun, status pesanan akan terlihat <b>PROSES</b> Namun produk tetap masuk <b>(SUKSES)</b>.
                    </div>
        <div class="card">
            <div class="card-header">
                <h4 class="card-title">Cek Status Transaksi</h4>
            </div>
            <div class="card-body">
                <form action="" method="GET">
                    <div class="form-group">
                        <label>Masukan No Invoice :</label>
                        <div class="row">
                            <div class="col-7">
                                <input class="form-control" text="text" placeholder="LSxxxxxx" name="invoice" value="<?= $order_id; ?>" autocomplete="off">
                            </div>
                            <div class="col-5">
                                <button class="btn btn-block btn-primary" type="submit">Check</button>
                            </div>
                        </div>
                    </div>
                </form>
                </div>
                </div>
                <?php if ($invoice === true): ?>
                <div class="card">
                <div class="card-body border" style="border-radius: 8px;overflow: auto;">
                    <div class="row">
                        <div class="col-7">
                            <input type="text" class="d-none" id="hi-invoice" value="<?= $fetch_pembelian['order_id']; ?>">
                            <h4 class="mb-2 text-primary" onclick="salin_invoice();">
                                #<?= $fetch_pembelian['order_id']; ?>
                                <i class="fa fa-copy"></i>
                            </h4>
                        </div>
                        <div class="col-5 text-right">
                            <?php
                            if ($fetch_pembelian['status'] == 'Pending') {
                                $badge_bg = 'warning';
                            } else if ($fetch_pembelian['status'] == 'Success') {
                                $badge_bg = 'success';
                            } else if ($fetch_pembelian['status'] == 'Processing') {
                                $badge_bg = 'primary';
                            } else if ($fetch_pembelian['status'] == 'Canceled') {
                                $badge_bg = 'danger';
                            } else {
                                $badge_bg = 'secondary';
                            }
                            ?>
                            <span class="badge badge-glow badge-pill mb-1 bg-<?= $badge_bg; ?>" style="font-size: 10px;padding: 10px;"><?= $fetch_pembelian['status']; ?></span>
                        </div>
                    </div>
                    <?php if ($fetch_pembelian['status'] == 'Pending'): ?>
                    <div class="alert p-1 alert-danger">
                        <b>Informasi:</b> segera lunasi tagihan kamu agar pesananmu segera kami proses. <br><br>Terimakasih
                    </div>
                    <?php endif;?>
                    <b>Rincian Pesanan : </b><br>
                    <table class="table border mb-2 table-striped mt-1">
                        <?php if($fetch_pembelian['games'] !== 'GARENA'): ?>
                        <tr>
                            <th>Target</th>
                            <td align="right"><?= $fetch_pembelian['target']; ?><?php if($fetch_pembelian['additional_target'] != null): ?>(<?= $fetch_pembelian['additional_target'] ?? null ;?>) <?php endif; ?></td>
                        </tr>
                        <?php endif ?>
                            <th>Harga</th>
                            <td align="right"><input type="text" class="d-none" id="hi-harga" value="<?= $fetch_pembelian['harga']; ?>"><h6 onclick="salin_harga();">
                                Rp. <?= number_format($fetch_pembelian['harga'],0,',','.'); ?>
                                <i class="fa fa-copy"></i>
                            </h4></td>
                        </tr>
                        <tr>
                            <th>Phone</th>
                            <td align="right"><?= $fetch_pembelian['phone']; ?></td>
                        </tr>
                        <tr>
                            <th>Order ID</th>
                            <td align="right"><?= $fetch_pembelian['order_id']; ?></td>
                        </tr>
                        <tr>
                            <th>Games</th>
                            <td align="right"><?= $fetch_pembelian['games']; ?></td>
                        </tr>
                        <tr>
                            <th>Produk</th>
                            <td align="right"><?= $fetch_pembelian['layanan']; ?></td>
                        </tr>
                        <tr>
                            <th>Metode</th>
                            <td align="right"><?= $fetch_pembelian['metode']; ?></td>
                        </tr>
                        <tr>
                            <th>Rekening</th>
                            <td align="right">
                                <?php if ($fetch_pembelian['metode'] == "QRIS"): ?>
                                <a href="#" target="_blank" class="btn btn-primary text-white" data-toggle="modal" data-target="#exampleModal-1"><i class="fas fa-qrcode"></i></a>
                                <?php else : ?>
                                <?= $fetch_pembelian['rek']; ?>
                                <?php endif; ?>
                            </td>
                        </tr>
                        <tr>
                            <th>Status</th>
                            <td align="right"><?= $fetch_pembelian['status']; ?></td>
                        </tr>
                        <tr>
                            <th>SN</th>
                            <td align="right"><?= $fetch_pembelian['sn']; ?></td>
                        </tr>
                        <tr>
                            <th>Tanggal Order</th>
                            <td align="right"><?= $fetch_pembelian['date_create']; ?></td>
                        </tr>
                        <tr>
                            <th>Update</th>
                            <td align="right"><?= $fetch_pembelian['date_update']; ?></td>
                        </tr>
                    </table>
                    <a href="/id" class="btn btn-primary btn-lg btn-block">Top Up Lagi</a>
                    <?php endif;?>
                </div>
            </div>
        </div>
	</div>
	
                        <div class="row justify-content-center">
                        <!-- Invoice -->
                        <div class="col-md-7 col-12">
                            <div class="card invoice-preview-card">
                                <div class="card-body invoice-padding pb-0">
                                    <!-- Header starts -->
                                    <div class="d-flex justify-content-between flex-md-row flex-column invoice-spacing mt-0">
                                        <div>
                                            <div class="logo-wrapper">
                                                <svg viewBox="0 0 139 95" version="1.1" xmlns="http://www.w3.org/2000/svg" xmlns:xlink="http://www.w3.org/1999/xlink" height="24">
                                                    <defs>
                                                        <linearGradient id="invoice-linearGradient-1" x1="100%" y1="10.5120544%" x2="50%" y2="89.4879456%">
                                                            <stop stop-color="#000000" offset="0%"></stop>
                                                            <stop stop-color="#FFFFFF" offset="100%"></stop>
                                                        </linearGradient>
                                                        <linearGradient id="invoice-linearGradient-2" x1="64.0437835%" y1="46.3276743%" x2="37.373316%" y2="100%">
                                                            <stop stop-color="#EEEEEE" stop-opacity="0" offset="0%"></stop>
                                                            <stop stop-color="#FFFFFF" offset="100%"></stop>
                                                        </linearGradient>
                                                    </defs>
                                                    <g stroke="none" stroke-width="1" fill="none" fill-rule="evenodd">
                                                        <g transform="translate(-400.000000, -178.000000)">
                                                            <g transform="translate(400.000000, 178.000000)">
                                                                <path class="text-primary" d="M-5.68434189e-14,2.84217094e-14 L39.1816085,2.84217094e-14 L69.3453773,32.2519224 L101.428699,2.84217094e-14 L138.784583,2.84217094e-14 L138.784199,29.8015838 C137.958931,37.3510206 135.784352,42.5567762 132.260463,45.4188507 C128.736573,48.2809251 112.33867,64.5239941 83.0667527,94.1480575 L56.2750821,94.1480575 L6.71554594,44.4188507 C2.46876683,39.9813776 0.345377275,35.1089553 0.345377275,29.8015838 C0.345377275,24.4942122 0.230251516,14.560351 -5.68434189e-14,2.84217094e-14 Z" style="fill: currentColor"></path>
                                                                <path d="M69.3453773,32.2519224 L101.428699,1.42108547e-14 L138.784583,1.42108547e-14 L138.784199,29.8015838 C137.958931,37.3510206 135.784352,42.5567762 132.260463,45.4188507 C128.736573,48.2809251 112.33867,64.5239941 83.0667527,94.1480575 L56.2750821,94.1480575 L32.8435758,70.5039241 L69.3453773,32.2519224 Z" fill="url(#invoice-linearGradient-1)" opacity="0.2"></path>
                                                                <polygon fill="#000000" opacity="0.049999997" points="69.3922914 32.4202615 32.8435758 70.5039241 54.0490008 16.1851325"></polygon>
                                                                <polygon fill="#000000" opacity="0.099999994" points="69.3922914 32.4202615 32.8435758 70.5039241 58.3683556 20.7402338"></polygon>
                                                                <polygon fill="url(#invoice-linearGradient-2)" opacity="0.099999994" points="101.428699 0 83.0667527 94.1480575 130.378721 47.0740288"></polygon>
                                                            </g>
                                                        </g>
                                                    </g>
                                                </svg>
                                                <h3 class="text-primary invoice-logo">Vuexy</h3>
                                            </div>
                                            <p class="card-text mb-25">Office 149, 450 South Brand Brooklyn</p>
                                            <p class="card-text mb-25">San Diego County, CA 91905, USA</p>
                                            <p class="card-text mb-0">+1 (123) 456 7891, +44 (876) 543 2198</p>
                                        </div>
                                        <div class="mt-md-0 mt-2">
                                            <h4 class="invoice-title">
                                                Invoice
                                                <span class="invoice-number">#3492</span>
                                            </h4>
                                            <div class="invoice-date-wrapper">
                                                <p class="invoice-date-title">Date Issued:</p>
                                                <p class="invoice-date">25/08/2020</p>
                                            </div>
                                            <div class="invoice-date-wrapper">
                                                <p class="invoice-date-title">Due Date:</p>
                                                <p class="invoice-date">29/08/2020</p>
                                            </div>
                                        </div>
                                    </div>
                                    <!-- Header ends -->
                                </div>

                                <hr class="invoice-spacing" />

                                <!-- Address and Contact starts -->
                                <div class="card-body invoice-padding pt-0">
                                    <div class="row invoice-spacing">
                                        <div class="col-xl-8 p-0">
                                            <h6 class="mb-2">Invoice To:</h6>
                                            <h6 class="mb-25">Thomas shelby</h6>
                                            <p class="card-text mb-25">Shelby Company Limited</p>
                                            <p class="card-text mb-25">Small Heath, B10 0HF, UK</p>
                                            <p class="card-text mb-25">718-986-6062</p>
                                            <p class="card-text mb-0">peakyFBlinders@gmail.com</p>
                                        </div>
                                        <div class="col-xl-4 p-0 mt-xl-0 mt-2">
                                            <h6 class="mb-2">Payment Details:</h6>
                                            <table>
                                                <tbody>
                                                    <tr>
                                                        <td class="pr-1">Total Due:</td>
                                                        <td><span class="font-weight-bold">$12,110.55</span></td>
                                                    </tr>
                                                    <tr>
                                                        <td class="pr-1">Bank name:</td>
                                                        <td>American Bank</td>
                                                    </tr>
                                                    <tr>
                                                        <td class="pr-1">Country:</td>
                                                        <td>United States</td>
                                                    </tr>
                                                    <tr>
                                                        <td class="pr-1">IBAN:</td>
                                                        <td>ETD95476213874685</td>
                                                    </tr>
                                                    <tr>
                                                        <td class="pr-1">SWIFT code:</td>
                                                        <td>BR91905</td>
                                                    </tr>
                                                </tbody>
                                            </table>
                                        </div>
                                    </div>
                                </div>
                                <!-- Address and Contact ends -->

                                <!-- Invoice Description starts -->
                                <div class="table-responsive">
                                    <table class="table">
                                        <thead>
                                            <tr>
                                                <th class="py-1">Task description</th>
                                                <th class="py-1">Rate</th>
                                                <th class="py-1">Hours</th>
                                                <th class="py-1">Total</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <tr>
                                                <td class="py-1">
                                                    <p class="card-text font-weight-bold mb-25">Native App Development</p>
                                                    <p class="card-text text-nowrap">
                                                        Developed a full stack native app using React Native, Bootstrap & Python
                                                    </p>
                                                </td>
                                                <td class="py-1">
                                                    <span class="font-weight-bold">$60.00</span>
                                                </td>
                                                <td class="py-1">
                                                    <span class="font-weight-bold">30</span>
                                                </td>
                                                <td class="py-1">
                                                    <span class="font-weight-bold">$1,800.00</span>
                                                </td>
                                            </tr>
                                            <tr class="border-bottom">
                                                <td class="py-1">
                                                    <p class="card-text font-weight-bold mb-25">Ui Kit Design</p>
                                                    <p class="card-text text-nowrap">Designed a UI kit for native app using Sketch, Figma & Adobe XD</p>
                                                </td>
                                                <td class="py-1">
                                                    <span class="font-weight-bold">$60.00</span>
                                                </td>
                                                <td class="py-1">
                                                    <span class="font-weight-bold">20</span>
                                                </td>
                                                <td class="py-1">
                                                    <span class="font-weight-bold">$1200.00</span>
                                                </td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </div>

                                <div class="card-body invoice-padding pb-0">
                                    <div class="row invoice-sales-total-wrapper">
                                        <div class="col-md-6 order-md-1 order-2 mt-md-0 mt-3">
                                            <p class="card-text mb-0">
                                                <span class="font-weight-bold">Salesperson:</span> <span class="ml-75">Alfie Solomons</span>
                                            </p>
                                        </div>
                                        <div class="col-md-6 d-flex justify-content-end order-md-2 order-1">
                                            <div class="invoice-total-wrapper">
                                                <div class="invoice-total-item">
                                                    <p class="invoice-total-title">Subtotal:</p>
                                                    <p class="invoice-total-amount">$1800</p>
                                                </div>
                                                <div class="invoice-total-item">
                                                    <p class="invoice-total-title">Discount:</p>
                                                    <p class="invoice-total-amount">$28</p>
                                                </div>
                                                <div class="invoice-total-item">
                                                    <p class="invoice-total-title">Tax:</p>
                                                    <p class="invoice-total-amount">21%</p>
                                                </div>
                                                <hr class="my-50" />
                                                <div class="invoice-total-item">
                                                    <p class="invoice-total-title">Total:</p>
                                                    <p class="invoice-total-amount">$1690</p>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <!-- Invoice Description ends -->

                                <hr class="invoice-spacing" />

                                <!-- Invoice Note starts -->
                                <div class="card-body invoice-padding pt-0">
                                    <div class="row">
                                        <div class="col-12">
                                            <span class="font-weight-bold">Note:</span>
                                            <span>It was a pleasure working with you and your team. We hope you will keep us in mind for future freelance
                                                projects. Thank You!</span>
                                        </div>
                                    </div>
                                </div>
                                <!-- Invoice Note ends -->
                            </div>
                        </div>
                        <!-- /Invoice -->
                       </div>
	
	
	
	
<div class="modal fade" id="exampleModal-1" tabindex="-1" aria-labelledby="exampleModalLabel-1" style="display: none;" aria-hidden="true">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="exampleModalLabel-2"><b>SHOW QRIS</b></h5><b>
                <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                <span aria-hidden="true">×</span>
                </button>
                </div>
                <div class="modal-body">
                    <div class="container">
                        <center><p>SCAN QRIS Berikut</p>
                            <img src="../assets/qris/<?=$fetch_pembelian['rek'];?>" class="img-thumbnail" alt="Lynch Store" width="304" height="236">
                        </center>
                    </div>
                </div>
            <div class="modal-footer">
            <button type="button" class="btn btn-danger waves-effect waves-light" data-dismiss="modal">Tutup</button>
            </div>
        </div>
    </div>
</div>
<script src="//cdn.jsdelivr.net/npm/sweetalert2@11"></script>
<script>
    function salin_invoice() {
        
        var copyText = document.getElementById("hi-invoice");
        
        copyText.select();
        copyText.setSelectionRange(0, 999999);
        navigator.clipboard.writeText(copyText.value);
        
        Swal.fire('Berhasil', 'Order ID berhasil disalin', 'success');
    }
</script>
<script>
    function salin_harga() {
        
        var copyText = document.getElementById("hi-harga");
        
        copyText.select();
        copyText.setSelectionRange(0, 999999);
        navigator.clipboard.writeText(copyText.value);
        
        Swal.fire('Berhasil', 'Harga berhasil disalin', 'success');
    }
</script>
<?php include_once '../layouts/footer.php'; ?>