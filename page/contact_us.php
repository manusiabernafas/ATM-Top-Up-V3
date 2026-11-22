<?php
session_start();
require_once '../mainconfig.php';
$guest = true;
if(isset($_POST['tombol'])){
    $tipe = $_POST['tipe'];
    $nick = $_POST['nick'];
    $phone = $_POST['phone'];
    $desk = $_POST['desk'];
    if(empty($tipe) OR empty($nick) OR empty($phone) OR empty($desk)){
        $_SESSION['alert'] = ['danger', 'Failed!', 'Harap Mengisi Semua Form Yang Ada.'];
    }else{
        $wapi = $db->query("SELECT * FROM options WHERE opt_name='tp-key'")->fetch_assoc();
        $wap = $db->query("SELECT * FROM options WHERE opt_name='tp-phone'")->fetch_assoc();
        $WhatsApp->sendMessage('https://waa.tpulsa.xyz/',$wapi['opt_value'],wap['opt_value'],"*".$tipe."*\n- Nama : *".$nick."*\n- Phone : *https://wa.me/".$phone."*\n*".$desk."*\n\n*BY ".config('web','title')."*");
        $_SESSION['alert'] = ['success', 'Success!', 'Pesan Telah Terkirim.'];
    }
}

include_once '../layouts/header.php'; ?>
<div class="row justify-content-center">
    <div class="col-md-6 col-12">
            

                <!-- contact us -->
                <section class="faq-contact">
                    <div class="row mt-5 pt-75">
                        <div class="col-12 text-center">
                            <h2>Kontak Kami</h2>
                            <p class="mb-3">
                                Silahkan hubungi kami melalui kontak berikut
                            </p>
                        </div>
                        <div class="col-sm-6">
                            <div class="card text-center faq-contact-card shadow-none py-1">
                                <div class="card-body">
                                    <div class="avatar avatar-tag bg-light-primary mb-2 mx-auto">
                                        <i data-feather="phone-call" class="font-medium-3"></i>
                                    </div>
                                    <h4><a href="https://wa.me/6283809200616">
                                        <span>WhatsApp</span>
                                    </a></h4>
                                    <span class="text-body">Jam Kerja 07:30 - 22:30</span>
                                </div>
                            </div>
                        </div>
                        <div class="col-sm-6">
                            <div class="card text-center faq-contact-card shadow-none py-1">
                                <div class="card-body">
                                    <div class="avatar avatar-tag bg-light-primary mb-2 mx-auto">
                                        <i data-feather="mail" class="font-medium-3"></i>
                                    </div>
                                    <h4><a href="mailto:emailanda@gmail.com"</h4>
                                        <span>Email</span>
                                        </a></h4>
                                    <span class="text-body">Jam Kerja 07:30 - 22:30</span>
                                </div>
                            </div>
                        </div>
                    </div>
                </section>
                <!--/ contact us -->
            
            
            
            
        
    </div>
</div>
<?php include_once '../layouts/footer.php'; ?>
