<?php
require_once '../../../mainconfig.php';
$check_provider = $db->query("SELECT * FROM provider ORDER BY id DESC");

$id = $_GET['id'];
if(!isset($id))
    die('No direct script access allowed!');
$query = mysqli_query($db, "SELECT * FROM layanan_pulsa WHERE id = '$id'");
$q = mysqli_fetch_assoc($query); 
$check_img = $db->query("SELECT * FRoM gambar_produk ORDER BY id DESC");
?>

<form method="POST">
<div class="form-group">
        <label>ID</label>
        <input type="text" class="form-control" name="pid" value="<?= $q['id']; ?>" readonly>
    </div>
<div class="form-group">
        <label>Layanan</label>
        <input type="text" class="form-control" name="layanan" value="<?= $q['layanan']; ?>">
    </div>
    <div class="form-group">
        <label>Gambar Produk</label>
        <select class="form-control" name="gambar" value="<?= $q['img'];?>">
				<option value="0">- Pilih Gambar Produk -</option>
				<?php while($fetch = $check_img->fetch_assoc()){?>
					<option value="<?= $fetch['img'];?>"><?= $fetch['nama_gambar'];?></option>
				<?php };?>
			</select>
			<small class="text-danger">*Now: <?= $q['img']; ?></small>
    </div>
<div class="form-group">
        <label>Note</label>
        <input type="text" class="form-control" name="note" value="<?= $q['note']; ?>">
    </div>
    <div class="form-group">
        <label>Harga Basic</label>
        <input type="text" class="form-control" value="<?= $q['harga'] - $q['profit']; ?>" name="harga">
    </div>
    <div class="form-group">
        <label>Harga Reseller</label>
        <input type="text" class="form-control" value="<?= $q['harga_reseller'] - $q['profit']; ?>" name="harga_ress">
    </div>
    <div class="form-group">
        <label>Harga Reseller Premium</label>
        <input type="text" class="form-control" value="<?= $q['harga_premium'] - $q['profit']; ?>" name="harga_prem">
    </div>
    <div class="form-group">
        <label>Type</label>
        <select class="form-control" name="tipe">
				<option value="0">- Select One -</option>
				
					<option value="VGAME" <?= $q['tipe'] == 'VGAME' ? 'selected' : '' ?>>Voucher Game</option>
					<option value="PULSA" <?= $q['tipe'] == 'PULSA' ? 'selected' : '' ?>>Pulsa</option>
					<option value="DATA" <?= $q['tipe'] == 'DATA' ? 'selected' : '' ?>>Paket Data</option>
					<option value="EMONEY" <?= $q['tipe'] == 'EMONEY' ? 'selected' : '' ?>>E-money</option>
					<option value="SMSDANTELPON" <?= $q['tipe'] == 'SMSDANTELPON' ? 'selected' : '' ?>>Sms & Telpon</option>
			</select>
    </div>
    <div class="form-group">
        <label>Status</label>
        <select class="form-control" name="status">
            <option value="Normal" <?= $q['status'] == 'Normal' ? 'selected' : '' ?>>Normal</option>
            <option value="Gangguan" <?= $q['status'] == 'Gangguan' ? 'selected' : '' ?>>Gangguan</option>
    </select>
    </div>
      <div class="form-group">
                <label>Provider</label>
                <select class="form-control" name="provider" >
                    <option value="">- Select One -</option>
                    <option value="DF" <?= $q['provider'] == 'DF' ? 'selected' : ''?>>DF</option>
                    <option value="AG" <?= $q['provider'] == 'AG' ? 'selected' : ''?>>AG</option>
                    <option value="VR" <?= $q['provider'] == 'VR' ? 'selected' : ''?>>VR</option>
                </select>
            </div>
    <hr>
    <div class="form-group">
        <div class="row">
            <div class="col-6">
                <button type="button" data-dismiss="modal" class="btn btn-block text-white bg-danger fw-bold">BACK</button>
            </div>
            <div class="col-6">
                <button type="submit" name="edit_layanan" class="btn btn-block text-white bg-primary fw-bold">CHANGE</button>
            </div>
        </div>
    </div>
</form>
