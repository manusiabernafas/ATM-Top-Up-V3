<?php
session_start();
require_once '../../mainconfig.php';
load('middleware', 'user');
if ($_SESSION['user']['level'] !== "Admin") {
    header('location:' . base_url('/id'));
}
$api = $db->query("SELECT * FROM options WHERE opt_name='cekid-key'")->fetch_assoc();
if (isset($_POST['tombol'])) {
    $ck = $_POST['ck-api'];
    $db->query("UPDATE options SET opt_value='$ck' WHERE opt_name='cekid-key'");
    $_SESSION['alert'] = ['success', 'Success!', 'Data berhasil di edit.'];
	exit(header("Location: ".base_url('/admin/setting/checkid')));
}
include_once '../../layouts/header_admin.php'; ?>

<style>
    .input-group-text {
        background: #e5e5e5;
    }
</style>
<div class="row justify-content-center">
    <div class="col-md-6 col-12">
        <div class="card">
            <div class="card-header">
                <h4 class="card-title">Api CheckName</h4>
            </div>
            <div class="card-body card-dashboard">
                <form action="" method="POST">
                    <div class="form-group">
                        <label>Api Key</label>
                        <input type="text" class="form-control" autocomplete="off" value="<?= $api['opt_value'];?>" name="ck-api">
                    </div>
                    <small>Silahkan dikembangkan lagi ya.. join <a href="https://discord.gg/KCAGkMaHM3">Discord</a></small>
                    <div class="text-right">
                        <button class="btn btn-primary" type="submit" name="tombol">Simpan</button>
                        <br><br>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>
<?php include_once '../../layouts/footer.php'; ?>