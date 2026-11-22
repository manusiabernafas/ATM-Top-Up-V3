<?php
session_start();
$guest = true;
require_once '../mainconfig.php';
include_once '../layouts/header.php';
?>

                    <!-- Stats Vertical Card -->
                    <div class="row">
                        <div class="col-xl-2 col-md-4 col-sm-6">
                            <div class="card text-center">
                                <div class="card-body">
                                    <div class="avatar bg-light-primary p-50 mb-1">
                                        <div class="avatar-content">
                                            <i data-feather="smartphone" class="font-medium-5"></i>
                                        </div>
                                    </div>
                                    <h5 class="font-weight-bolder">Halaman Utama</h5>
                                    <p class="card-text">Silahkan Ke Halaman Utama <?= config('web', 'title_web') ?></p>
                                </div>
                            </div>
                        </div>
                        <div class="col-xl-2 col-md-4 col-sm-6">
                            <div class="card text-center">
                                <div class="card-body">
                                    <div class="avatar bg-light-warning p-50 mb-1">
                                        <div class="avatar-content">
                                            <i data-feather="grid" class="font-medium-5"></i>
                                        </div>
                                    </div>
                                    <h5 class="font-weight-bolder">Pilih Product</h5>
                                    <p class="card-text">Kami Menyediakan Banyak Produk Seperti ( Game, Pulsa, Ewallet, Dll), Pilih Game Yang Kamu Ingin-Kan.</p>
                                </div>
                            </div>
                        </div>
                        <div class="col-xl-2 col-md-4 col-sm-6">
                            <div class="card text-center">
                                <div class="card-body">
                                    <div class="avatar bg-light-secondary p-50 mb-1">
                                        <div class="avatar-content">
                                            <i data-feather="edit-3" class="font-medium-5"></i>
                                        </div>
                                    </div>
                                    <h5 class="font-weight-bolder">Lengkapi Form</h5>
                                    <p class="card-text">Silahkan Isi Form User Id Dan Server Id/ No Hp/ Email,  Pastikan User Id Anda Benar.</p>
                                </div>
                            </div>
                        </div>
                        <div class="col-xl-2 col-md-4 col-sm-6">
                            <div class="card text-center">
                                <div class="card-body">
                                    <div class="avatar bg-light-primary p-50 mb-1">
                                        <div class="avatar-content">
                                            <i data-feather="mouse-pointer" class="font-medium-5"></i>
                                        </div>
                                    </div>
                                    <h5 class="font-weight-bolder">Pilih Nominal</h5>
                                    <p class="card-text">Pilih Nominal Topup Yang Kamu Inginkan, Kami Menjamin Harga Termurah Dan Legal 100%.</p>
                                </div>
                            </div>
                        </div>
                        <div class="col-xl-2 col-md-4 col-sm-6">
                            <div class="card text-center">
                                <div class="card-body">
                                    <div class="avatar bg-light-info p-50 mb-1">
                                        <div class="avatar-content">
                                            <i data-feather="mouse-pointer" class="font-medium-5"></i>
                                        </div>
                                    </div>
                                    <h5 class="font-weight-bolder">Metode Pembayaran</h5>
                                    <p class="card-text">Silahkan Pilih Satu Metode Pembayaran Kami Menyediakan Metode Pembayaran Virtual Account, Ewallet, Qris, Dan Gerai Seperti Alfamart & indomart.</p>
                                </div>
                            </div>
                        </div>
                        <div class="col-xl-2 col-md-4 col-sm-6">
                            <div class="card text-center">
                                <div class="card-body">
                                    <div class="avatar bg-light-danger p-50 mb-1">
                                        <div class="avatar-content">
                                            <i data-feather="smartphone" class="font-medium-5"></i>
                                        </div>
                                    </div>
                                    <h5 class="font-weight-bolder">Whatsapp</h5>
                                    <p class="card-text">Masukkan Nomor WhatsApp Anda, Contoh 628****</p>
                                </div>
                            </div>
                        </div>
                        <div class="col-xl-2 col-md-4 col-sm-6">
                            <div class="card text-center">
                                <div class="card-body">
                                    <div class="avatar bg-light-success p-50 mb-1">
                                        <div class="avatar-content">
                                            <i data-feather="shopping-cart" class="font-medium-5"></i>
                                        </div>
                                    </div>
                                    <h5 class="font-weight-bolder">Beli</h5>
                                    <p class="card-text">Klik Beli Sekarang, Untuk Melanjutkan Kehalaman Invoice.</p>
                                </div>
                            </div>
                        </div>
                        <div class="col-xl-2 col-md-4 col-sm-6">
                            <div class="card text-center">
                                <div class="card-body">
                                    <div class="avatar bg-light-success p-50 mb-1">
                                        <div class="avatar-content">
                                            <i data-feather="credit-card" class="font-medium-5"></i>
                                        </div>
                                    </div>
                                    <h5 class="font-weight-bolder">Pembayaran</h5>
                                    <p class="card-text">Silahkan Melakukan Pembayaran Ke Nomor Tujuan Yang Tertera Pada Invoice.</p>
                                </div>
                            </div>
                        </div>
                        <div class="col-xl-2 col-md-4 col-sm-6">
                            <div class="card text-center">
                                <div class="card-body">
                                    <div class="avatar bg-light-success p-50 mb-1">
                                        <div class="avatar-content">
                                            <i data-feather="check-circle" class="font-medium-5"></i>
                                        </div>
                                    </div>
                                    <h5 class="font-weight-bolder">Proses</h5>
                                    <p class="card-text">Jika Telah Berhasil Melakukan Pembayaran, Otomatis Item Yang Kamu Beli Akan Langsung Di Proses Sistem.</p>
                                </div>
                            </div>
                        </div>
                    </div>
                    <!--/ Stats Vertical Card -->

            
<?php include_once '../layouts/footer1.php'; ?>