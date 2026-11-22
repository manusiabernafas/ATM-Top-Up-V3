<?php
require_once '../mypulsaa.app/auth-regis.php';
require_once '../layouts/header.php';
?>
	    <div class="row justify-content-center">
            <div class="col-12 col-md-5">
                <div class="card">
                    <div class="card-body">
                        <div class="header-title text-center">
                            <h2><img src="<?= opt_get('aWNvbi13ZWI=') ?>" height="50">
                        <?= config('web','title_web');?></h2>
                        </div>
                        
                        
                                <form method="POST" class="form form-vertical">
                                    <input type="hidden" id="csrf_token" name="csrf_token" value="<?= csrf_token() ?>">
                                    <div class="row">
                                        <div class="col-12">
                                            <div class="form-group">
                                                <label class="form-label">Nama Lengkap<font color="red" size="1rem">*</font></label>
                                                <div class="input-group input-group-merge">
                                                    <input type="text" class="form-control" name="name" id="user-name" placeholder="Nama Lengkap">
                                                </div>
                                            </div>
                                        </div>
                                        <div class="col-12">
                                            <div class="form-group">
                                                <label class="form-label">Email<font color="red" size="1rem">*</font></label>
                                                <div class="input-group input-group-merge">
                                                    <input type="email" class="form-control" name="email" id="user-name" placeholder="email">
                                                </div>
                                            </div>
                                        </div>
                                        <div class="col-12">
                                            <div class="form-group">
                                                <label class="form-label">Whatsapp<font color="red" size="1rem">*</font></label>
                                                <div class="input-group input-group-merge">
                                                    <input type="number" class="form-control" name="phone" id="user-name" placeholder="628xxxxxxxxxx">
                                                </div>
                                            </div>
                                        </div>
                                        <div class="col-12">
                                            <div class="form-group">
                                                <label class="form-label">Username<font color="red" size="1rem">*</font></label>
                                                <div class="input-group input-group-merge">
                                                    <input type="text" class="form-control" name="user" id="user-name" placeholder="Username">
                                                </div>
                                            </div>
                                        </div>
                                        <div class="col-12">
                                            <div class="form-group">
                                                <div class="d-flex justify-content-between">
                                                    <label>Password<font color="red" size="1rem">*</font></label>
                                                </div>
                                                <div class="input-group form-password-toggle">
                                                    <input type="password" class="form-control" name="pass" id="user-name" placeholder="******">
                                                    <div class="input-group-append">
                                                        <span class="input-group-text cursor-pointer"><i data-feather="eye"></i></span>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="col-12">
                                            <div class="form-group">
                                                
                                                <button style="background-color:#7367F0;color:white;" type="submit" name="register" class="btn btn-block btn-inline">Daftar</button>
                                            </div>
                                        </div>
                                        <div class="col-12">
                                        </div>
                                    </div>
                                    <div class="login-footer">
                                    </div>
                                </form>
                                <div class="divider my-2">
                                    <div class="divider-text">or</div>
                                </div>
                                <p class="text-center mt-2">
                                    <span>Sudah Mempunyai Akun?</span>
                                    <a href="/auth/login">
                                        <span>Masuk</span>
                                    </a>
                                </p>
                            </div>
                        </div>
                    </div>
                </div>
<?php require '../layouts/footer.php';?>