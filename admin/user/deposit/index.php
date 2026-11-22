<?php
session_start();
require_once '../../../mainconfig.php';
load('middleware', 'user');
$date = date('Y-m-d H:i:s');
if ($_SESSION['user']['level'] !== "Admin") {
    header('location:' . base_url('/id'));

}
$data = $db->query("SELECT * FROM deposit ORDER BY id ASC");
if (isset($_GET['tolak'])) {
    $tolak = addslashes(trim(htmlspecialchars(mysqli_real_escape_string($db, $_GET['tolak']))));
    mysqli_query($db, "UPDATE deposit SET status='Canceled' WHERE id = '$tolak'");
    
    $_SESSION['alert'] = ['success', 'Success!', 'Data deposit berhasil di Tolak.'];
    exit(header("Location: ".base_url('/admin/user/deposit/index.php')));
}
if (isset($_GET['terima'])) {
    $terima = addslashes(trim(htmlspecialchars(mysqli_real_escape_string($db, $_GET['terima']))));
    $wapi = $db->query("SELECT * FROM options WHERE opt_name='tp-key'")->fetch_assoc();
    $wap = $db->query("SELECT * FROM options WHERE opt_name='tp-phone'")->fetch_assoc();
    $ch = $db->query("SELECT * FROM deposit WHERE id='$terima'")->fetch_assoc();
    mysqli_query($db, "UPDATE deposit SET status='Success' WHERE id = '$terima'");
    $true = $db->query("UPDATE users SET saldo=saldo+{$ch['get_saldo']} WHERE username='{$ch['username']}'");
   // $WhatsApp->sendMessage('https://wabot.myrigaming.my.id/',$wapi['opt_value'],$wap['opt_value'],"*Status Deposit Success*\n- Username : *".$ch['username']."*\n- Status : *".$ch['status']."*\nSaldo Didapat : *".$ch['get_saldo']."*\n\n*BY ".config('web','title')."*");
    $_SESSION['alert'] = ['success', 'Success!', 'Data deposit berhasil di Terima.'];
    exit(header("Location: ".base_url('/admin/user/deposit/index.php')));
}
if (isset($_GET['hapus'])) {
    $hapus = addslashes(trim(htmlspecialchars(mysqli_real_escape_string($db, $_GET['hapus']))));
    
    mysqli_query($db, "DELETE FROM deposit WHERE id = '$hapus'");
    
    $_SESSION['alert'] = ['success', 'Success!', 'Data deposit berhasil di Hapus.'];
    exit(header("Location: ".base_url('/admin/user/deposit/index.php')));
}
include_once '../../../layouts/header_admin.php'; ?>
<div class="row">
        <div class="col-12">
            <div class="card">
                <div class="card-header">
                    <h4 class="card-title">Kelola Deposit</h4>
                </div>
                <div class="card-body card-dashboard">
                    <div class="table-responsive">
                        	<table class="table table-striped zero-configuration">
                                <tr>
                                    <th>Username</th>
                                    <th>Metode</th>
                                    <th>Amount</th>
                                    <th>Status</th>
                                    <th>Act.</th>
                                </tr>
                            <?php
                            while($dataa = $data->fetch_assoc()):
                            if($dataa['status'] == "Success") {
                                $label = "success";
                                $icon = "mdi mdi-checkbox-marked-circle-outline";
                            } else if($dataa['status'] == "Canceled") {
                                $label = "danger";
                                $icon = "mdi mdi-close-circle-outline";
                            }else if($dataa['status'] == "Pending"){
                                $label= "warning";
                                $icon = "mdi mdi-alert-circle-outline";
                            }?>
                            <tr>
                            <td><?=$dataa['username'];?></td>
                            <td><?=$dataa['metode'];?></td>
                            <td><?=$dataa['amount'];?></td>
                            <td><span class="text-<?php echo $label; ?>"><i class="<?php echo $icon; ?>"></i> <?php echo $dataa['status']; ?></td>
                            <td style="white-space: nowrap;">
                                <?php if($dataa['status'] !== "Success" && $dataa['status'] !== "Canceled"):?>
                                <a class="btn btn-relief-success btn-sm" href="/admin/user/deposit/index.php?terima=<?=$dataa['id'];?>">Terima</a>
                                <?php endif;?>
                                <?php if($dataa['status'] !== "Canceled" && $dataa['status'] !== "Success"):?>
                                <a class="btn btn-relief-warning btn-sm" href="/admin/user/deposit/index.php?tolak=<?= $dataa['id']; ?>">Tolak</a>
                                <?php endif;?>
                                <a class="btn btn-relief-danger btn-sm" href="/admin/user/deposit/index.php?hapus=<?= $dataa['id']; ?>">Hapus</a>
                            </td>
                            </tr>
                            <?php endwhile;?>
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </div>
<?php include_once '../../../layouts/footer.php'; ?>