<?php
session_start();
require_once '../mainconfig.php';
include_once '../layouts/header.php';
$data = $db->query("SELECT DISTINCT operator FROM layanan_pulsa WHERE tipe = 'VGAME' ORDER BY operator ASC");
$data_ppob = $db->query("SELECT DISTINCT operator FROM layanan_pulsa WHERE tipe NOT IN ('VGAME') ORDER BY operator ASC");
?>
<div class="row justify-content-center">
    <div class="col-12">
        <div class="card">
            <div class="card-body">
                <h4 class="card-title">
                        <i data-feather="tag"></i>
                        Daftar Harga
                    </h4>
                    <ul class="nav nav-tabs nav-fill" id="myTab" role="tablist">
            <li class="nav-item">
                <a class="nav-link active" data-toggle="pill" style="font-size:12px;" href="#PPOB">Pulsa & Ppob</a>
            </li>
            <li class="nav-item">
                <a class="nav-link" data-toggle="pill" style="font-size:12px;" href="#Games">Game</a>
            </li>
            <li class="nav-item">
                <a class="nav-link" data-toggle="pill" style="font-size:12px;" href="#SMM">SOSMED</a>
            </li>
        </ul>
        <div class="tab-content">
<div id="PPOB" class="tab-pane active">
			<div class="form-group col-12">
                                        <select class="form-control" name="oper" id="oper">
                                            <option value="0"> Pilih Produk</option>
                                            <?php while($daa = $data_ppob->fetch_assoc()):?>
                                                <option value="<?= $daa['operator'];?>"><?= $daa['operator'];?></option>
                                            <?php endwhile;?>
                                        </select>
                                    </div>
	        <div class="col-md-12">
		<div id="laya">
		    <div class="table-responsive">
		        <table class="table border table-striped mb-0">
          <thead>
            <tr>
              <th class="text-center" rowspan="2" style="vertical-align:middle">ID</th>
              <th class="text-center" rowspan="2" style="vertical-align:middle" >Layanan</th>
              <th class="text-center" colspan="3" style="vertical-align:middle">Harga</th>
              <th class="text-center" rowspan="2" style="vertical-align:middle">Status </th>
            </tr>
            <tr>
                <th class="text-center" rowspan="2" style="vertical-align:middle" >Basic</th>
              <th class="text-center" rowspan="2" style="vertical-align:middle">Reseller</th>
              <th class="text-center" rowspan="2" style="vertical-align:middle" >VIP</th>
            </tr>
          </thead>
          <tbody>
            <?php
              $page = (isset($_POST['page']))? $_POST['page'] : 1;
              $limit = 15; 
              $limit_start = ($page - 1) * $limit;
              $no = $limit_start + 1;
 
              $query = "SELECT * FROM layanan_pulsa WHERE tipe NOT IN ('VGAME') ORDER BY rand() ASC LIMIT $limit_start, $limit";
              $layanan = $db->query($query);
              while ($row = $layanan->fetch_assoc()) {
                  if($row['status'] == "Normal") {
                                $label = "success";
                                $icon = "mdi mdi-checkbox-marked-circle-outline";
                            } else if($row['status'] == "Gangguan") {
                                $label = "danger";
                                $icon = "mdi mdi-close-circle-outline";
                            }
            ?>
              <tr class="text-center">
                <td><?php echo $row['service_id']; ?></td>
                <td><?php echo $row["layanan"]; ?></td>
                <td>Rp <?php echo number_format($row['harga'],0,',','.'); ?></td>
                <td>Rp <?php echo number_format($row['harga_reseller'],0,',','.'); ?></td>
                <td>Rp <?php echo number_format($row['harga_premium'],0,',','.'); ?></td>                                   
                                    <td><span class="text-<?php echo $label; ?>"><i class="<?php echo $icon; ?>"></i> <?php echo $row['status']; ?></span></td>
              </tr>
            <?php } ?>
          </tbody>
        </table>
		</div>
		</div>
		</div>
		</div>
		<div id="Games" class="tab-pane fade">
		    <div class="form-group col-12">
                                        <select class="form-control" name="operator" id="operator">
                                            <option value="0"> Pilih Games</option>
                                            <?php while($dataa = $data->fetch_assoc()):?>
                                                <option value="<?= $dataa['operator'];?>"><?= $dataa['operator'];?></option>
                                            <?php endwhile;?>
                                        </select>
                                    </div>
			        <div class="col-md-12">
		<div id="layanan">
		    <div class="table-responsive">
		        <table class="table border table-striped mb-0">
          <thead>
            <tr>
              <th class="text-center" rowspan="2" style="vertical-align:middle">ID</th>
              <th class="text-center" rowspan="2" style="vertical-align:middle" >Layanan</th>
              <th class="text-center" colspan="3" style="vertical-align:middle">Harga</th>
              <th class="text-center" rowspan="2" style="vertical-align:middle">Status </th>
            </tr>
            <tr>
                <th class="text-center" rowspan="2" style="vertical-align:middle" >Basic</th>
              <th class="text-center" rowspan="2" style="vertical-align:middle">Reseller</th>
              <th class="text-center" rowspan="2" style="vertical-align:middle" >VIP</th>
            </tr>
          </thead>
          <tbody>
            <?php
              $page = (isset($_POST['page']))? $_POST['page'] : 1;
              $limit = 15; 
              $limit_start = ($page - 1) * $limit;
              $no = $limit_start + 1;
 
              $query = "SELECT * FROM layanan_pulsa WHERE tipe='VGAME' ORDER BY rand() ASC LIMIT $limit_start, $limit";
              $layanan = $db->query($query);
              while ($row = $layanan->fetch_assoc()) {
                  if($row['status'] == "Normal") {
                                $label = "success";
                                $icon = "mdi mdi-checkbox-marked-circle-outline";
                            } else if($row['status'] == "Gangguan") {
                                $label = "danger";
                                $icon = "mdi mdi-close-circle-outline";
                            }
            ?>
              <tr class="text-center">
                <td><?php echo $row['service_id']; ?></td>
                <td><?php echo $row["layanan"]; ?></td>
                <td>Rp <?php echo number_format($row['harga'],0,',','.'); ?></td>
                <td>Rp <?php echo number_format($row['harga_reseller'],0,',','.'); ?></td>
                <td>Rp <?php echo number_format($row['harga_premium'],0,',','.'); ?></td>                                   
                                    <td><span class="text-<?php echo $label; ?>"><i class="<?php echo $icon; ?>"></i> <?php echo $row['status']; ?></span></td>
              </tr>
            <?php } ?>
          </tbody>
        </table>
		</div>
		</div>
		</div>
		<br>
		</div>
		<div id="SMM" class="tab-pane fade">
			<div class="form-group col-12">
                                        <select class="form-control" name="opder" id="odper">
                                            <option value="0"> Pilih Produk</option>
                                            <?php while($daa = $data_ppob->fetch_assoc()):?>
                                                <option value="<?= $daa['operator'];?>"><?= $daa['operator'];?></option>
                                            <?php endwhile;?>
                                        </select>
                                    </div>
	        <div class="col-md-12">
		<div id="smm">
		    <div class="table-responsive">
		        <table class="table border table-striped mb-0">
          <thead>
            <tr>
              <th class="text-center" rowspan="2" style="vertical-align:middle">Code Produk</th>
              <th class="text-center" rowspan="2" style="vertical-align:middle" >Layanan</th>
              <th class="text-center" colspan="3" style="vertical-align:middle">Harga</th>
              <th class="text-center" rowspan="2" style="vertical-align:middle">Status </th>
            </tr>
            <tr>
                <th class="text-center" rowspan="2" style="vertical-align:middle" >Basic</th>
              <th class="text-center" rowspan="2" style="vertical-align:middle">Reseller</th>
              <th class="text-center" rowspan="2" style="vertical-align:middle" >VIP</th>
            </tr>
          </thead>
          <tbody>
            <?php
              $page = (isset($_POST['page']))? $_POST['page'] : 1;
              $limit = 15; 
              $limit_start = ($page - 1) * $limit;
              $no = $limit_start + 1;
 
              $query = "SELECT * FROM layanan_pulsa WHERE tipe='SOSMED' ORDER BY rand() ASC LIMIT $limit_start, $limit";
              $layanan = $db->query($query);
              while ($row = $layanan->fetch_assoc()) {
                  if($row['status'] == "Normal") {
                                $label = "success";
                                $icon = "mdi mdi-checkbox-marked-circle-outline";
                            } else if($row['status'] == "Gangguan") {
                                $label = "danger";
                                $icon = "mdi mdi-close-circle-outline";
                            }
            ?>
              <tr class="text-center">
                <td><?php echo $row['service_id']; ?></td>
                <td><?php echo $row["layanan"]; ?></td>
                <td>Rp <?php echo number_format($row['harga'],0,',','.'); ?></td>
                <td>Rp <?php echo number_format($row['harga_reseller'],0,',','.'); ?></td>
                <td>Rp <?php echo number_format($row['harga_premium'],0,',','.'); ?></td>                                   
                                    <td><span class="text-<?php echo $label; ?>"><i class="<?php echo $icon; ?>"></i> <?php echo $row['status']; ?></span></td>
              </tr>
            <?php } ?>
          </tbody>
        </table>
		</div>
		</div>
		</div>
		</div>
</div>
		</div>
</div>
		
				
<script src="https://code.jquery.com/jquery-1.11.0.min.js"></script>
	<script type="text/javascript">
		$(document).ready(function() {
			$("#operator").change(function() {
			    var operator = $("#operator").val();
			    $.ajax({
			        url: '<?= base_url() ?>ajax/list/list-layanan.php',
			        data  : 'operator=' + operator,
			        type: 'POST',
			        dataType: 'html',
			        success: function(msg) {
				        $("#layanan").html(msg);
			        }
		        });
	        });
		});
		</script>
			<script type="text/javascript">
		$(document).ready(function() {
			$("#oper").change(function() {
			    var oper = $("#oper").val();
			    $.ajax({
			        url: '<?= base_url() ?>ajax/list/list-layanan1.php',
			        data  : 'oper=' + oper,
			        type: 'POST',
			        dataType: 'html',
			        success: function(msg) {
				        $("#laya").html(msg);
			        }
		        });
	        });
		});
		</script>
		</div>
      </div>
<!-- Dashboard Ecommerce ends -->
<?php include_once '../layouts/footer.php'; ?>