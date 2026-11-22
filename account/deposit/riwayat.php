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
                <h4 class="card-title"><i class="fas fa-history"></i> History Deposit</h4>
            </div>
            <div class="card-body card-dashboard">
                <div class="table-responsive">
                    <table class="table table-hover table-striped border">
                        <tr>
                            <th width="10">No.</th>
                            <th>Deposit ID</th>
                            <th>Jumlah Transfer</th>
                            <th>Saldo Yang Didapat</th>
                            <th>Status</th>
                            <th>Aksi</th>
                        </tr>
                        <?php 
                        $no = 1;
                        $query_deposit = mysqli_query($db, "SELECT * FROM deposit WHERE username='".$_SESSION['user']['username']."' ORDER BY id DESC");
                        while($fetch_deposit = mysqli_fetch_assoc($query_deposit)): 
                        ?>
                        <tr>
                            <td><?= $no++; ?></td>
                            <td><code><?= $fetch_deposit['order_id']; ?></code></td>
                            <td>Rp <?= number_format($fetch_deposit['amount'],0,',','.'); ?></td>
                            <td>Rp <?= number_format($fetch_deposit['get_saldo'],0,',','.'); ?></td>
                            <td>
                                <?php
                                if ($fetch_deposit['status'] == 'Pending') {
                                    $badge_bg = 'warning';
                                } else if ($fetch_deposit['status'] == 'Success') {
                                    $badge_bg = 'success';
                                } else if ($fetch_deposit['status'] == 'Processing') {
                                    $badge_bg = 'primary';
                                } else if ($fetch_deposit['status'] == 'Canceled') {
                                    $badge_bg = 'danger';
                                } else {
                                    $badge_bg = 'secondary';
                                }
                                ?>
                                <span class="badge badge-pill bg-<?= $badge_bg; ?>" style="font-size: 11px;padding: 5px;"><?= $fetch_deposit['status']; ?></span>
                            </td>
                            <td>
                                <a class="btn btn-relief-info btn-sm" href="/account/deposit/detail.php?id=<?= $fetch_deposit['id'] ?>"><i class="fa fa-search"></i> Detail</a>
                            </td>
                        </tr>
                        <?php endwhile; ?>
                        <?php if (mysqli_num_rows($query_deposit) == 0): ?>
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





























