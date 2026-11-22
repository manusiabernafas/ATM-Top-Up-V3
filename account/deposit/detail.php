<?php
session_start();
require_once '../../mainconfig.php';
load('middleware', 'user');

if ($_SESSION['user']['level'] == "") {
    header('location:' . base_url('/id'));
}

if (isset($_GET['id'])) {
    $id = addslashes(trim(htmlspecialchars($_GET['id'])));
    
    if (!empty($id)) {
        $query_pembelian = mysqli_query($db, "SELECT * FROM deposit WHERE id = '$id'");
        
        if (mysqli_num_rows($query_pembelian) === 1) {
            $fetch_pembelian = mysqli_fetch_assoc($query_pembelian);
        } else {
            header('location: /account/');
        }
    } else {
        header('location: /account/');
    }
} else {
    header('location: /account/');
}

include_once '../../layouts/header_admin.php'; ?>

<div class="row justify-content-center">
    <div class="col-md-6 col-12">
        <div class="card">
            <div class="card-header">
                <h4 class="card-title">Detail Deposit</h4>
            </div>
            <div class="card-body card-dashboard">
                <div class="table-responsive">
                    <table class="table border table-striped mb-1">
                        <tr>
                            <th>Username</th>
                            <td align="right"><?= $fetch_pembelian['username']; ?></td>
                        </tr>
                        <tr>
                            <th>Order ID</th>
                            <td align="right"><?= $fetch_pembelian['order_id']; ?></td>
                        </tr>
                        <tr>
                            <th>Jumlah Transfer</th>
                            <td align="right">Rp. <?= number_format($fetch_pembelian['amount'],0,',','.'); ?></td>
                        </tr>
                        <tr>
                            <th>Saldo Diterima</th>
                            <td align="right">Rp. <?= number_format($fetch_pembelian['get_saldo'],0,',','.'); ?></td>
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
                            <th>Status</th>
                            <td align="right"><?= $fetch_pembelian['status']; ?></td>
                        </tr>
                        <tr>
                            <th>Tanggal Deposit</th>
                            <td align="right"><?= $fetch_pembelian['date_create']; ?></td>
                        </tr>
                        <tr>
                            <th>Update</th>
                            <td align="right"><?= $fetch_pembelian['date_update']; ?></td>
                        </tr>
                    </table>
                </div>
                <a href="/account/deposit/riwayat" class="btn btn-warning float-left">Kembali</a>
            </div>
        </div>
    </div>
</div>
<?php include_once '../../layouts/footer.php'; ?>