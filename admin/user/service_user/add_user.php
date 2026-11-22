<?php
session_start();
require_once '../../../mainconfig.php';
load('middleware', 'user');
if ($_SESSION['user']['level'] !== "Admin") {
    header('location:' . base_url('/id'));
}
if (strtolower($_SERVER['HTTP_X_REQUESTED_WITH']) == 'xmlhttprequest') { ?>
<form method="POST">
<div class="form-group">
        <label>Nama Lengkap</label>
        <input class="form-control" placeholder="Ex:YtbRiGaming" name="name">
    </div>
<div class="form-group">
        <label>Username</label>
        <input class="form-control" placeholder="Ex:YtbRiGaming" name="username">
    </div>
<div class="form-group">
        <label>Password</label>
        <input type="text" class="form-control" placeholder="password" name="password">
    </div>
<div class="form-group">
        <label>Phone</label>
        <input class="form-control" name="phone" placeholder="62813*******">
    </div>
<div class="form-group">
        <label>Email</label>
        <input class="form-control" name="email" placeholder="email@gmail.com">
    </div>
<div class="form-group">
        <label>Level</label>
        <select class="form-control" name="level">
				<option value="0">- Select Level -</option>
				<option value="Member">Member</option>
				<option value="Reseller">Reseller</option>
				<option value="Vip">Vip</option>
				<option value="Admin">Admin</option>
			</select>
    </div>
    <hr>
    <div class="form-group">
        <div class="row">
            <div class="col-6">
                <button type="button" data-dismiss="modal" class="btn btn-block text-white bg-danger fw-bold">BACK</button>
            </div>
            <div class="col-6">
                <button type="submit" name="add_user" class="btn btn-block text-white bg-primary fw-bold">ADD</button>
            </div>
        </div>
    </div>
</form>
<?php } ?>