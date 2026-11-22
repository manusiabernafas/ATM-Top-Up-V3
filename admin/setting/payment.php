<?php
session_start();
require '../../mainconfig.php';
load('middleware', 'user');

if ($_SESSION['user']['level'] !== "Admin") {
    header('location:' . base_url('/id'));
}
if(isset($_POST['tombol_tripay'])){
    $key = $_POST['api_key'];
    $id = $_POST['api_id'];
    $merchant = $_POST['merchant_id'];
    if(empty($merchant) OR empty($id) OR empty($key)){
        $_SESSION['alert'] = ['danger','Failed!','Masih Ada Form Yang Kosong'];
        exit(header("Location: ".base_url('/admin/setting/payment')));
    }else{
        $db->query("UPDATE payment SET merchant_id='$merchant', api_id='$id', api_key='$key' WHERE code='Tripay'");
        $_SESSION['alert'] = ['success','Success','Tripay Berhasil Diperbarui'];
        exit(header("Location: ".base_url('/admin/setting/payment')));
        
    }
}
if(isset($_POST['tombol_mutasi'])){
    $key = $_POST['api_token'];
    if(empty($key)){
        $_SESSION['alert'] = ['danger','Failed!','Masih Ada Form Yang Kosong'];
        exit(header("Location: ".base_url('/admin/setting/payment')));
    }else{
        $db->query("UPDATE payment SET api_key='$key' WHERE code='Mutasi'");
        $_SESSION['alert'] = ['success','Success','Mutasi.co.id Berhasil Diperbarui'];
        exit(header("Location: ".base_url('/admin/setting/payment')));
        
    }
}
$tripay = $db->query("SELECT * FROM payment WHERE code='Tripay'")->fetch_assoc();
$mutasi = $db->query("SELECT * FROM payment WHERE code='Mutasi'")->fetch_assoc();
require '../../layouts/header_admin.php';?>
<div class="row justify-content-center">
    <div class="col-12">
        <ul class="nav nav-tabs nav-fill" id="myTab" role="tablist">
            <li class="nav-item mr-1 ml-1">
                <a class="nav-link active" style="font-size:12px;" data-toggle="pill" href="#Tripay">Tripay</a>
            </li>
            <li class="nav-item mr-1 ml-1">
                <a class="nav-link" data-toggle="pill" style="font-size:12px;" href="#Mutasi">Mutasi.co.id</a>
            </li>
            <li class="nav-item mr-1 ml-1">
                <a class="nav-link" data-toggle="pill" style="font-size:12px;" href="#Duitku">Ipaymu</a>
            </li>
        </ul>
        <div class="tab-content">
            <div id="Tripay" class="tab-pane active">
                <div class="card">
                    <div class="card-header">
                        <h4 class="card-title">Tripay</h4>
                    </div>
                    <div class="card-body">
                        <form action="" method="POST" enctype="multipart/form-data">
                            <div class="form-group">
                                <label class="mb-1">Merchant ID</label>
                                    <input type="text" class="form-control" name="merchant_id" placeholder="UREE X 404" value="<?= $tripay['merchant_id'];?>">
                                </div>
                                <div class="form-group">
                                    <label class="mb-1">Api Key</label>
                                        <input type="text" class="form-control" name="api_key" placeholder="UREE X 404" value="<?= $tripay['api_key'];?>">
                                </div>
                                <div class="form-group">
                                    <label class="mb-1">Private Key</label>
                                    <input type="text" class="form-control" name="api_id" placeholder="UREE X 404" value="<?= $tripay['api_id'];?>">
                                </div>
                                <div class="text-right">
                                    <button class="btn btn-light" type="reset">Batal</button>
                                    <button class="btn btn-relief-primary" type="submit" name="tombol_tripay">Tambah</button>
                                </div>
                            </form>
                        </div>
                    </div>
                </div>
                <div id="Mutasi" class="tab-pane fade">
                <div class="card">
                    <div class="card-header">
                        <h4 class="card-title">Coming soon</h4>
                    </div>
                    <div class="card-body">
                        <form action="" method="POST" enctype="multipart/form-data">
                                <div class="form-group">
                                    <label class="mb-1">Api Token</label>
                                        <input type="text" class="form-control" name="api_token" placeholder="UREE X 404" value="<?= $mutasi['api_key'];?>">
                                </div>
                                <div class="text-right">
                                    <button class="btn btn-light" type="reset">Batal</button>
                                    <button class="btn btn-relief-primary" type="submit" name="tombol_mutasi">Tambah</button>
                                </div>
                            </form>
                        </div>
                    </div>
                </div>
                <div id="Duitku" class="tab-pane fade">
                <div class="card">
                    <div class="card-header">
                        <h4 class="card-title">Coming Soon</h4>
                    </div>
                    <div class="card-body">
                        <form action="" method="POST" enctype="multipart/form-data">
                                <div class="form-group">
                                    <label class="mb-1">Api Token</label>
                                        <input type="text" class="form-control" name="api_token" placeholder="UREE X 404" value="<?= $mutasi['api_key'];?>">
                                </div>
                                <div class="text-right">
                                    <button class="btn btn-light" type="reset">Batal</button>
                                    <button class="btn btn-relief-primary" type="submit" name="tombol_ipaymu">Tambah</button>
                                </div>
                            </form>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
<?php require '../../layouts/footer.php';?>