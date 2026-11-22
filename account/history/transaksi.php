<?php
session_start();
require_once '../../mainconfig.php';
load('middleware', 'user');

if ($_SESSION['user']['level'] == "") {
    header('location:' . base_url());
}
include_once '../../layouts/header.php'; ?>
<div class="row justify-content-center">
    <div class="col-md-12 col-12">
        <div class="card">
            <div class="card-header">
                <h4 class="card-title">History Transaksi</h4>
            </div>
            <div class="card-body card-dashboard">
                <div class="table-responsive">
                    <table class="table table-hover table-striped border">
                        <tr>
                            <th width="10">No</th>
                            <th>Nomor HP</th>
                            <th>Order ID</th>
                            <th>Produk</th>
                            <th>Harga</th>
                            <th>Target</th>
                            <th>Status</th>
                            <th>Action</th>
                        </tr>
                        <?php 
                        $no = 1;
                        $query_pembelian_guest = mysqli_query($db, "SELECT * FROM pembelian_guest WHERE username='".$_SESSION['user']['username']."' ORDER BY id DESC");
                        while($fetch_pembelian_guest = mysqli_fetch_assoc($query_pembelian_guest)): 
                        ?>
                        <tr>
                            <td><?= $no++; ?></td>
                            <td><?= $fetch_pembelian_guest['phone']; ?></td>
                            <td><code><?= $fetch_pembelian_guest['order_id']; ?></code></td>
                            <td><?= $fetch_pembelian_guest['layanan']; ?></td>
                            <td style="white-space: nowrap;">Rp <?= number_format($fetch_pembelian_guest['harga'],0,',','.'); ?></td>
                            <td><b><input type="text" class="form-control" name="target" value="<?= $fetch_pembelian_guest['target']; ?>" disabled></td>
                            <td>
                                <?php
                                if ($fetch_pembelian_guest['status'] == 'Pending') {
                                    $badge_bg = 'warning';
                                } else if ($fetch_pembelian_guest['status'] == 'Success') {
                                    $badge_bg = 'success';
                                } else if ($fetch_pembelian_guest['status'] == 'Processing') {
                                    $badge_bg = 'primary';
                                } else if ($fetch_pembelian_guest['status'] == 'Canceled') {
                                    $badge_bg = 'danger';
                                } else {
                                    $badge_bg = 'secondary';
                                }
                                ?>
                                <span class="badge badge-pill bg-<?= $badge_bg; ?>" style="font-size: 11px;padding: 5px;"><?= $fetch_pembelian_guest['status']; ?></span>
                            </td>
                            <td>
                                <a class="btn btn-relief-info btn-sm" href="/account/history/detail.php?id=<?= $fetch_pembelian_guest['id'] ?>">Detail</a>
                            </td>
                        </tr>
                        <?php endwhile; ?>
                        <?php if (mysqli_num_rows($query_pembelian_guest) == 0): ?>
                        <tr>
                            <td colspan="7" align="center">Tidak ada data</td>
                        </tr>
                        <?php endif; ?>
                    </table>
                </div>
            </div>
        </div>
    </div>
</div>
<script src="//cdn.jsdelivr.net/npm/sweetalert2@11"></script>
<script>
    function salin_all_email() {
        
        var copyText = document.getElementById("all-email");
        
        copyText.select();
        copyText.setSelectionRange(0, 99999);
        navigator.clipboard.writeText(copyText.value);
        
        Swal.fire('Berhasil', 'Email berhasil disalin', 'success');
    }
</script>
<?php include_once '../../layouts/footer.php'; ?>





























