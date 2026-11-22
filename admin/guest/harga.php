<?php
session_start();
require_once '../../mainconfig.php';
load('middleware', 'user');

if ($_SESSION['user']['level'] !== "Admin") {
    header('location:' . base_url('/id'));
}

if(isset($_POST['mem-tombol'])){
    $mems = $_POST['member'];
    $prem = $_POST['premium'];
    $ress = $_POST['reseller'];
    if(!$prem || !$mems || !$ress){
        $_SESSION['alert'] = ['danger', 'Failed!', 'Masih ada data yang kosong.'];
    }else{
        $db->query("UPDATE options SET opt_value='$mems' WHERE opt_name='df_harga_member'");
	    $db->query("UPDATE options SET opt_value='$prem' WHERE opt_name='df_harga_premium'");
	    $db->query("UPDATE options SET opt_value='$ress' WHERE opt_name='df_harga_reseller'");
	    $_SESSION['alert'] = ['success', 'Success!', 'Berhasil Update Harga.'];
    }
}
if (isset($_POST['btn_kostum'])) {
    if (isset($_POST['id']) AND isset($_POST['harga'])) {
        $layanan_id = $_POST['id'];
        
        $query_produk = mysqli_query($db, "SELECT * FROM layanan_pulsa WHERE id = '$layanan_id'");
        
        if (mysqli_num_rows($query_produk) === 1) {
            $fetch_produk = mysqli_fetch_assoc($query_produk);
            
            foreach($_POST['harga'] as $metode_id => $harga) {
                if ($harga !== $fetch_produk['harga']) {
                    $query_harga = mysqli_query($db, "SELECT * FROM harga_guest WHERE layanan_id = '$layanan_id' AND metode_id = '$metode_id'");
                    
                    if (mysqli_num_rows($query_harga) === 0) {
                        mysqli_query($db, "INSERT INTO harga_guest VALUES ('','$layanan_id','$metode_id','$harga','Games')");
                    } else {
                        $fetch_harga = mysqli_fetch_assoc($query_harga);
                        
                        mysqli_query($db, "UPDATE harga_guest SET harga = '$harga' WHERE id = '".$fetch_harga['id']."'");
                    }
                }
            }
            
            $_SESSION['alert'] = ['success', 'Success!', 'Kostum harga berhasil.'];
        	exit(header("Location: ".base_url('/admin/guest/harga.php')));
        } else {
            $_SESSION['alert'] = ['danger', 'Failed!', 'Produk tidak ditemukan.'];
        }
    } else {
        $_SESSION['alert'] = ['danger', 'Failed!', 'Kostum harga gagal.'];
    }
}
$harga = $db->query("SELECT * FROM options WHERE opt_name='df_harga_member'")->fetch_assoc();
$harga_prem = $db->query("SELECT * FROM options WHERE opt_name='df_harga_premium'")->fetch_assoc();
$harga_ress = $db->query("SELECT * FROM options WHERE opt_name='df_harga_reseller'")->fetch_assoc();
    
include_once '../../layouts/header_admin.php'; ?>
<style>
    .box-games-harga.text-white h5 {
        color: #fff !important;
    }
</style>
<div class="row justify-content-center">
    <div class="col-md-10 col-12">
        <div class="card">
            <div class="card-header">
                <h4 class="card-title">Kostum Harga</h4>
            </div>
            <div class="card-body card-dashboard">
                <form action="" method="POST">
                    <span>Dalam Bentuk Persen (%)</span>
                    <div class="form-group">
                        <label>Harga Basic: </label>
                        <input type="text" class="form-control" placeholder="MyPulsaa" autocomplete="off" value="<?= $harga['opt_value']; ?>" name="member">
                    </div>
                    <div class="form-group">
                        <label>Harga Reseller</label>
                        <input type="text" class="form-control" placeholder="MyPulsaa" autocomplete="off" value="<?= $harga_ress['opt_value']; ?>" name="reseller">
                    </div>
                    <div class="form-group">
                        <label>Harga Vip</label>
                        <input type="text" class="form-control" placeholder="MyPulsaa" autocomplete="off" value="<?= $harga_prem['opt_value']; ?>" name="premium">
                    </div>
                    <div class="text-right">
                        <button class="btn btn-relief-primary" type="submit" name="mem-tombol">Simpan</button>
                    </div>
                </form>
            </div>
        </div>
    </div>
    <div class="col-md-10 col-12">
        <div class="card">
            <div class="card-header">
                <h4 class="card-title">Harga</h4>
            </div>
            <div class="card-body">
                <div class="row">
                    <div class="col-md-4">
                        <?php
                        $query_games_guest = mysqli_query($db, "SELECT * FROM games_guest");
                        while($fetch_games_guest = mysqli_fetch_assoc($query_games_guest)): 
                        ?>
                        <div id="btn-games-<?= $fetch_games_guest['id']; ?>" class="border mb-1 box-games-harga" style="border-radius: 8px;padding: 8px;cursor: pointer;" onclick="show_produk('<?= $fetch_games_guest['product']; ?>', '<?= $fetch_games_guest['id']; ?>');">
                            <img src="/assets/games/<?= $fetch_games_guest['img']; ?>" width="35" class="mr-1 d-inline-block" style="border-radius: 5px;">
                            <h5 class="d-inline-block"><?= $fetch_games_guest['name']; ?></h5>
                        </div>
                        <?php endwhile; ?>
                    </div>
    <div class="col-md-8">
        <div class="table-responsive">
            <table class="table border">
                <thead>
                    <tr class="text-center">
                        <th rowspan="2">No</th>
                        <th rowspan="2">Produk</th>
                        <th colspan="3">Harga</th>
                    </tr>
                    <tr class="text-center">
                        <th>Basic</th>
                        <th>Reseller</th>
                        <th>Vip</th>
                    </tr>
                </thead>
               <tbody id="result-ajax-produk">
                    <tr>
                        <td colspan="4" align="center">Tidak ada produk</td>
                    </tr>
               </tbody>
             </table>
        </div>
    </div>
</div>

<?php include_once '../../layouts/footer.php'; ?>
<script>
    function show_produk(produk, id) {
        $(".box-games-harga").removeClass('bg-primary text-white');
        $("#btn-games-" + id).addClass('bg-primary text-white');
        
        $.ajax({
            url: '<?= base_url(); ?>/admin/guest/ajax/get-harga.php',
            data: 'produk=' + produk,
            type: 'POST',
            dataType: 'html',
            success: function(result) {
                $("#result-ajax-produk").html(result);
            }
        });
    }
    </script>















