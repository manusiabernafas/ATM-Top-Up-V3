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
        <div class="alert p-1 alert-danger"><marquee>
    <b>Note:</b> Untuk pembelian menggunakan saldo akun, status pesanan akan terlihat <b>PROSES</b> Namun produk tetap masuk <b>(SUKSES)</b>.</marquee>
                    </div>
        <div class="card">
            <div class="card-header">
                <h4 class="card-title">Check Invoice</h4>
            </div>
            <div class="card-body">
                <form action="" method="GET">
                    <div class="form-group">
                        <label>Masukan No Invoice :</label>
                        <div class="row">
                            <div class="col-7">
                                <input class="form-control" text="text" placeholder="INVxxxxxx" name="invoice" value="<?= $order_id; ?>" autocomplete="off">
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
                            <th>Tujuan</th>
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
<div class="modal fade" id="exampleModal-1" tabindex="-1" aria-labelledby="exampleModalLabel-1" style="display: none;" aria-hidden="true">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="exampleModalLabel-2"><b> QRIS</b></h5><b>
                <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                <span aria-hidden="true">×</span>
                </button>
                </div>
                <div class="modal-body">
                    <div class="container">
                        <center><p>SCAN QRIS Berikut</p>
                            <img src="../assets/qris/<?=$fetch_pembelian['rek'];?>" class="img-thumbnail" alt="QRIS CODE" width="304" height="236">
                            
                        </center>
                        <p>Cara Melakukan Pembayaran Via Qris<p>
                        <ol>
                        <li> Masuk ke aplikasi dompet digital Anda yang telah mendukung QRIS</li>
<li> Pindai/Scan QR Code yang tersedia</li>
<li> Akan muncul detail transaksi. Pastikan data transaksi sudah sesuai</li>
<li> Selesaikan proses pembayaran Anda</li>
<li> Transaksi selesai. Simpan bukti pembayaran Anda</li>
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