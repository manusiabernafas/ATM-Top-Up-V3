<?php
session_start();
require_once '../../mainconfig.php';
load('middleware', 'user');

if ($_SESSION['user']['level'] !== "Admin") {
    header('location:' . base_url('/id'));
}
$nmr = $db->query("SELECT * FROM options WHERE opt_name='tp-phone'")->fetch_assoc();
$api = $db->query("SELECT * FROM options WHERE opt_name='tp-key'")->fetch_assoc();
if (isset($_POST['tombol'])) {
	$nomor = $_POST['nomor'];
	$key = $_POST['key'];
	$db->query("UPDATE options SET opt_value='$nomor' WHERE opt_name='tp-phone'");
	$db->query("UPDATE options SET opt_value='$key' WHERE opt_name='tp-key'");
	$_SESSION['alert'] = ['success', 'Success!', 'Data berhasil di edit.'];
	exit(header("Location: ".base_url('/admin/setting/whatsapp')));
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
                <h4 class="card-title">Whatsapp Bot</h4>
            </div>
            <div class="card-body card-dashboard">
                <form action="" method="POST">
                    <div class="form-group">
                        <label>Nomor WhatsApp</label>
                        <input type="number" class="form-control" placeholder="Masukkan Nomor WhatsApp" autocomplete="off" value="<?= $nmr['opt_value']; ?>" name="nomor">
                    </div>
                    <div class="form-group">
                        <label>API KEY</label>
                        <input type="text" class="form-control" placeholder="Masukkan Api Key" autocomplete="off" value="<?= $api['opt_value']; ?>" name="key">
                    </div>
                    <div class="text-right">
                        <button class="btn btn-relief-primary" type="submit" name="tombol">Simpan</button>
                    </div>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>
<div class="row justify-content-center">
<div class="col-md-6 col-12">
        <div class="card">
  
  <div class="card-body">
    <h5 class="card-title">Informasi Whatsapp Bot</h5>
    <p class="card-text">Silahkan dikembangkan lagi ya.. join discord https://discord.gg/KCAGkMaHM3</p>
    </div>
  </div>

</div>
<?php include_once '../../layouts/footer.php'; ?>