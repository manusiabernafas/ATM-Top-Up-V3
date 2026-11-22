<?php
session_start();
$invoice = false;

require_once '../../mainconfig.php';
load('middleware', 'user');

if ($_SESSION['user']['level'] == "") {
    header('location:' . base_url('/id'));
}
if (isset($_GET['invoice'])) {
    $order_id = $_GET['invoice'];
    
    $query_pembelian_guest = mysqli_query($db, "SELECT * FROM deposit WHERE order_id = '$order_id'");
    
    if (mysqli_num_rows($query_pembelian_guest) === 1) {
        
        $fetch_pembelian = mysqli_fetch_assoc($query_pembelian_guest);
        
        $invoice = true;
    } else {
        $_SESSION['alert'] = ['danger', 'Failed!', 'Invoice tidak ditemukan.'];
    }
        if(isset($_POST['cancel'])){
        $db->query("UPDATE deposit SET status='Canceled' WHERE order_id='$order_id'");
        header('location: '.base_url('/account/deposit'));
    }
}
require_once '../../layouts/header.php';
?>
<style>
	.app-content {
	    margin-left: 0 !important;
	}
	.card-header {
	    border-bottom: 1px solid #edecec !important;
	    margin-bottom: 20px;
	}
</style>
<div class="row justify-content-center">
    <div class="col-12 col-md-6">
                <?php if ($invoice === true): ?>
                <div class="card">
                <div class="card-body border" style="border-radius: 8px;overflow: auto;">
                    <div class="row">
                        <div class="col-7">
                            <input type="text" class="d-none" id="hi-invoice" value="<?= $fetch_pembelian['order_id']; ?>">
                            <h4 class="mb-2 text-primary" onclick="salin_invoice();">
                                #<?= $fetch_pembelian['order_id']; ?>
                                <i class="fas fa-copy"></i>
                            </h4>
                        </div>
                        <div class="col-5 text-right">
                            <?php
                            if ($fetch_pembelian['status'] == 'Pending') {
                                $badge_bg = 'warning';
                            } else if ($fetch_pembelian['status'] == 'Success') {
                                $badge_bg = 'success';
                            } else if ($fetch_pembelian['status'] == 'Canceled') {
                                $badge_bg = 'danger';
                            }
                            ?>
                            <span class="badge badge-glow badge-pill mb-1 bg-<?= $badge_bg; ?>" style="font-size: 10px;padding: 10px;"><?= $fetch_pembelian['status']; ?></span>
                        </div>
                    </div>
                    <?php if ($fetch_pembelian['status'] == 'Pending'): ?>
                    <div class="alert p-1 alert-warning">
                        <b><cite>Informasi:</b><cite> segera lunasi tagihan kamu agar saldo segera masuk ke akun kamu.</cite></span>
                        </cite></b>
                    </div>
                    <?php endif;?>
                    <b>Rincian Deposit : </b><br>
                    <table class="table border mb-2 table-striped mt-1">
                        <tr>
                            <th> ID</th>
                            <td align="right"><?= $fetch_pembelian['order_id']; ?></td>
                        </tr>
                        <tr>
                            <th>Metode</th>
                            <td align="right"><?= $fetch_pembelian['metode']; ?></td>
                        </tr>
                        <tr>
                            <th>Rekening</th>
                            <td align="right">
                                <?php if (filter_var($fetch_pembelian['tujuan'], FILTER_VALIDATE_URL)): ?>
                                <a href="<?= $fetch_pembelian['tujuan']; ?>" target="_blank" class="btn btn-outline-primary btn-sm rounded-pill">Invoice</a>
                                <?php else : ?>
                                <?= $fetch_pembelian['tujuan']; ?>
                                <?php endif; ?>
                            </td>
                        </tr>
                        <tr>
                            <th>Jumlah Transfer</th>
                            <td align="right">Rp <?= number_format($fetch_pembelian['amount'],0,',','.'); ?></td>
                        </tr>
                        <tr>
                            <th>Saldo Didapat</th>
                            <td align="right">Rp <?= number_format($fetch_pembelian['get_saldo'],0,',','.'); ?></td>
                        </tr>
                        <tr>
                            <th>Status</th>
                            <td align="right"><?= $fetch_pembelian['status']; ?></td>
                        </tr>
                        <tr>
                            <th>Tanggal Topup</th>
                            <td align="right"><?= $fetch_pembelian['date_create']; ?></td>
                        </tr>
                        <tr>
                            <th>Update</th>
                            <td align="right"><?= $fetch_pembelian['date_update']; ?></td>
                        </tr>
                    </table>
                    <form id="form-cancel" method="POST">
                    <button class="btn btn-block btn-danger waves-effect waves-float waves-light" type="submit" name="cancel">Batalkan Deposit</button>
                    </form>
                </div>
            </div>
            <?php endif;?>
        </div>
	</div>
<script src="//cdn.jsdelivr.net/npm/sweetalert2@11"></script>
<script>
    function salin_invoice() {
        
        var copyText = document.getElementById("hi-invoice");
        
        copyText.select();
        copyText.setSelectionRange(0, 999999);
        navigator.clipboard.writeText(copyText.value);
        
        Swal.fire('Berhasil', 'ID Deposit Berhasil Di Salin', 'success');
    }
</script>
<?php include_once '../../layouts/footer.php'; ?>