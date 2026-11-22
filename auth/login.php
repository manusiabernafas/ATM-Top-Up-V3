<?php
session_start();
require_once '../mainconfig.php';
load('middleware', 'guest');
// load('middleware', 'csrf');
require_once '../mypulsaa.app/auth-login.php';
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
                                                <div class="custom-control custom-checkbox d-flex justify-content-between">
                                                    <input type="checkbox" name="remember" id="remember" value="1" class="custom-control-input">
                                                    <label class="custom-control-label" for="remember">Ingat Saya</label>
                                                    </label>
                                                </div>
                                                
                                                <br>
                                                <button style="background-color:#7367F0;color:white;" type="submit" name="login" class="btn btn-block btn-inline">Masuk</button>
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
                                    <span>Belum Mempunyai Akun?</span>
                                    <a href="/auth/register">
                                        <span>Daftar Sekarang</span>
                                    </a>
                                </p>
                                
                            </div>
                        </div>
                    </div>
                </div>
<?php require '../layouts/footer.php';?>