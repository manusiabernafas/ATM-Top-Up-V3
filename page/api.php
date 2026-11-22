<?php
session_start();
$guest = true;
require_once '../mainconfig.php';
include_once '../layouts/header.php';
?>
<div class="row justify-content-center">
     <div class="col-12">
    <ul class="nav nav-pills nav-fill horitab-scroll" id="myTab" role="tablist">
            <li class="nav-item">
                <a class="nav-link active" style="font-size:12px;" data-toggle="pill" href="#Order">Order</a>
            </li>
            <li class="nav-item">
                <a class="nav-link" data-toggle="pill" style="font-size:12px;" href="#Profile">Profile</a>
            </li>
            <li class="nav-item">
                <a class="nav-link" data-toggle="pill" style="font-size:12px;" href="#Layanan">Layanan</a>
            </li>
            <li class="nav-item">
                <a class="nav-link" data-toggle="pill" style="font-size:12px;" href="#CheckId">Games</a>
            </li>
            <li class="nav-item">
                <a class="nav-link" data-toggle="pill" style="font-size:12px;" href="#Mutasi">Mutasi</a>
            </li>
        </ul></div>
</div>
<div class="tab-content">
<div id="Order" class="tab-pane active">
<div class="content-detached content-center">
    <div class="content-body">
        <div class="card">
            <div class="card-header">
                <h4 id="order" class="card-title">Order & Status</h4>
            </div>
            <div class="card-content collapse show" aria-expanded="true">
                <div class="card-body">
                    <div class="card-text">
                        <p>[<code>POST</code>] <?= base_url('/api/order') ?></p>
                    </div>
                    <div class="table-responsive">
                        <table class="table table-striped table-borderless mb-0">
                            <thead>
                                <tr>
                                    <th>Parameter</th>
                                    <th>Type</th>
                                    <th>Value</th>
                                    <th>WAJIB</th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr>
                                    <td>key</td>
                                    <td><code>string</code></td>
                                    <td>berisi apikey anda.</td>
                                    <td>Ya</td>
                                </tr>
                                <tr>
                                    <td>sign</td>
                                    <td><code>string</code></td>
                                    <td>berisi formula md5(API ID + API KEY + SKU + ORDER ID).</td>
                                    <td>Ya</td>
                                </tr>
                                <tr>
                                    <td>order_id</td>
                                    <td><code>string</code></td>
                                    <td><i>berisi order id dari website anda</i></td>
                                    <td>Ya</td>
                                </tr>
                                <tr>
                                    <td>sku</td>
                                    <td><code>string</code></td>
                                    <td>berisi kode layanan, <a href="<?= base_url('/page/pricelist') ?>" target="blank">cek disini</a>.</td>
                                    <td>Ya</td>
                                </tr>
                                <tr>
                                    <td>userid</td>
                                    <td><code>string</code></td>
                                    <td>berisi data id tujuan</td>
                                    <td>Ya</td>
                                </tr>
                                <tr>
                                    <td>zoneid</td>
                                    <td><code>string</code></td>
                                    <td>berisi data zone tujuan bila ada</td>
                                    <td>TIDAK</td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                    <h4 class="mt-3">Example Response</h4>
                    <pre>
                        <code class="language-json">
<?= json_encode([
    'result' => true,
    'data' => [
            'order_id' => 'INV7263738',
            'userid' => '123456781',
            'zoneid' => '1234',
            'games' => 'MOBILE LEGEND',
            'layanan' => 'MOBILELEGEND - 12 Diamond',
            'status' => 'Pending',
            'sn' => '',
            'saldo' => '40021',
            'price' => '3631'
        ],'message' => 'Pesanan berhasil, pesanan akan Segera diproses.'
], JSON_PRETTY_PRINT) ?>
                        </code>
                    </pre>
                </div>
            </div>
        </div>
    </div>
</div>
</div>
<div id="Layanan" class="tab-pane fade">
<div class="content-detached content-center">
    <div class="content-body">
        <div class="card">
            <div class="card-header">
                <h4 id="services" class="card-title">Layanan</h4>
                <div class="heading-elements">
                    <ul class="list-inline mb-0">
                        <li><a data-action="collapse"><i class="feather icon-chevron-down"></i></a></li>
                        <li><a data-action="expand"><i class="feather icon-maximize"></i></a></li>
                    </ul>
                </div>
            </div>
            <div class="card-content collapse show" aria-expanded="true">
                <div class="card-body">
                    <div class="card-text">
                        <p>[<code>POST</code>] <?= base_url('/api/layanan') ?></p>
                    </div>
                    <div class="table-responsive">
                        <table class="table table-striped table-borderless mb-0">
                            <thead>
                                <tr>
                                    <th>Parameter</th>
                                    <th>Type</th>
                                    <th>Value</th>
                                    <th>WAJIB</th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr>
                                    <td>key</td>
                                    <td><code>string</code></td>
                                    <td>berisi apikey anda.</td>
                                    <td>Ya</td>
                                </tr>
                                <tr>
                                    <td>sign</td>
                                    <td><code>string</code></td>
                                    <td>berisi formula md5(API ID + API KEY).</td>
                                    <td>Ya</td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                    <h4 class="mt-3">Example Response</h4>
                    <pre>
                        <code class="language-json">
<?= json_encode([
    'result' => true,
    'data' => [
        [
            'sku' => 'ML10',
            'games' => 'MOBILE LEGEND',
            'layanan' => 'MOBILELEGEND - 10 Diamonds',
            'price' => 1836,
            'status' => 'Normal'
        ],
    ],
    'message' => 'Daftar layanan berhasil didapatkan.'
], JSON_PRETTY_PRINT) ?>
                        </code>
                    </pre>
                </div>
            </div>
        </div>
    </div>
</div>
</div>
<div id="CheckId" class="tab-pane fade">
<div class="content-detached content-center">
    <div class="content-body">
        <div class="card">
            <div class="card-header">
                <h4 id="services" class="card-title">Check ID Games</h4>
                <div class="heading-elements">
                    <ul class="list-inline mb-0">
                        <li><a data-action="collapse"><i class="feather icon-chevron-down"></i></a></li>
                        <li><a data-action="expand"><i class="feather icon-maximize"></i></a></li>
                    </ul>
                </div>
            </div>
            <div class="card-content collapse show" aria-expanded="true">
                <div class="card-body">
                    <div class="card-text">
                        <p>[<code>POST</code>] <?= base_url('/api/game') ?></p>
                    </div>
                    <div class="table-responsive">
                        <table class="table table-striped table-borderless mb-0">
                            <thead>
                                <tr>
                                    <th>Parameter</th>
                                    <th>Type</th>
                                    <th>Value</th>
                                    <th>WAJIB</th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr>
                                    <td>key</td>
                                    <td><code>string</code></td>
                                    <td>berisi apikey anda.</td>
                                    <td>Ya</td>
                                </tr>
                                <tr>
                                    <td>game</td>
                                    <td><code>string</code></td>
                                    <td><a href="<?= base_url('/page/game.txt');?>">Lihat Disini</a></td>
                                    <td>Ya</td>
                                </tr>
                                <tr>
                                    <td>userid</td>
                                    <td><code>string</code></td>
                                    <td>berisi userid</td>
                                    <td>Ya</td>
                                </tr>
                                <tr>
                                    <td>zoneid</td>
                                    <td><code>string</code></td>
                                    <td>berisi zoneid</td>
                                    <td>TIDAK</td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                    <h4 class="mt-3">Example Response</h4>
                    <pre>
                        <code class="language-json">
<?= json_encode([
    'result' => true,
    'status' => 200,
    'data' => [
            'nickname' => 'contoh',
            'userid' => '123456781'
        ],
    'msg' => 'Nickname Berhasil didapatkan',
], JSON_PRETTY_PRINT) ?>
                        </code>
                    </pre>
                </div>
            </div>
        </div>
    </div>
</div>
</div>
<div id="Profile" class="tab-pane fade">
<div class="content-detached content-center">
    <div class="content-body">
        <div class="card">
            <div class="card-header">
                <h4 id="order" class="card-title">Profile</h4>
                <div class="heading-elements">
                    <ul class="list-inline mb-0">
                        <li><a data-action="collapse"><i class="feather icon-chevron-down"></i></a></li>
                        <li><a data-action="expand"><i class="feather icon-maximize"></i></a></li>
                    </ul>
                </div>
            </div>
            <div class="card-content collapse show" aria-expanded="true">
                <div class="card-body">
                    <div class="card-text">
                        <p>[<code>POST</code>] <?= base_url('/api/profile') ?></p>
                    </div>
                    <div class="table-responsive">
                        <table class="table table-striped table-borderless mb-0">
                            <thead>
                                <tr>
                                    <th>Parameter</th>
                                    <th>Type</th>
                                    <th>Value</th>
                                    <th>WAJIB</th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr>
                                    <td>key</td>
                                    <td><code>string</code></td>
                                    <td>berisi apikey anda.</td>
                                    <td>Ya</td>
                                </tr>
                                <tr>
                                    <td>sign</td>
                                    <td><code>string</code></td>
                                    <td>berisi formula md5(API ID + API KEY).</td>
                                    <td>Ya</td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                    <h4 class="mt-3">Example Response</h4>
                    <pre>
                        <code class="language-json">
<?= json_encode([
    'result' => true,
    'data' => [
        'full_name' => isset($data_user) ? $data_user['name'] : 'your full name',
        'username' => isset($data_user) ? $data_user['username'] : 'junaa store',
        'email' => isset($data_user) ? $data_user['email'] : 'cs@junaa.store',
        'phone' => isset($data_user) ? $data_user['phone'] : '628xxxxxxxxx',
        'saldo' => isset($data_user) ? (int)$data_user['saldo'] : '0',
        'level' => isset($data_user) ? $data_user['level'] : 'Member',
        'registered' => isset($data_user) ? $data_user['register_at'] : date('Y-m-d H:i:s'),
    ],
    'message' => 'Successfully got your account details.'
], JSON_PRETTY_PRINT) ?>
                        </code>
                    </pre>
                </div>
            </div>
        </div>
    </div>
</div>
</div>
<div id="Mutasi" class="tab-pane fade">
<div class="content-detached content-center">
    <div class="content-body">
        <div class="card">
            <div class="card-header">
                <h4 id="order" class="card-title">Mutasi BCA</h4>
                <div class="heading-elements">
                    <ul class="list-inline mb-0">
                        <li><a data-action="collapse"><i class="feather icon-chevron-down"></i></a></li>
                        <li><a data-action="expand"><i class="feather icon-maximize"></i></a></li>
                    </ul>
                </div>
            </div>
            <div class="card-content collapse show" aria-expanded="true">
                <div class="card-body">
                    <div class="card-text">
                        <p>[<code>POST</code>] <?= base_url('/api/mutasi-bca') ?></p>
                    </div>
                    <div class="table-responsive">
                        <table class="table table-striped table-borderless mb-0">
                            <thead>
                                <tr>
                                    <th>Parameter</th>
                                    <th>Type</th>
                                    <th>Value</th>
                                    <th>WAJIB</th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr>
                                    <td>key</td>
                                    <td><code>string</code></td>
                                    <td>berisi apikey anda.</td>
                                    <td>Ya</td>
                                </tr>
                                <tr>
                                    <td>username</td>
                                    <td><code>string</code></td>
                                    <td>berisi username IBanking BCA Anda.</td>
                                    <td>Ya</td>
                                </tr>
                                <tr>
                                    <td>password</td>
                                    <td><code>string</code></td>
                                    <td>berisi password IBanking BCA Anda.</td>
                                    <td>Ya</td>
                                </tr>
                                <tr>
                                    <td>from</td>
                                    <td><code>date</code></td>
                                    <td>berisi tanggal sebelumnya (<?=date('Y-m-d', strtotime("-7 days"));?>).</td>
                                    <td>Ya</td>
                                </tr>
                                <tr>
                                    <td>to</td>
                                    <td><code>date</code></td>
                                    <td>berisi tanggal hari ini (<?=date('Y-m-d');?>) .</td>
                                    <td>Ya</td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                    <h4 class="mt-3">Example Response</h4>
                    <pre>
                        <code class="language-json">
<?= json_encode([
    'result' => true,
    'data' => [[
        'date' => date('Y-m-d'),
        'description' => 'TRSF E-BANKING CR 0110\/FTSCY\/WS95051',
        'amount' => '109,000.00',
        'type' => 'CR',
    ]],
    'message' => 'Myutasi Berhasil Didapatkan.'
], JSON_PRETTY_PRINT) ?>
                        </code>
                    </pre>
                </div>
            </div>
        </div>
    </div>
</div>
</div>
<?php require '../layouts/footer.php';?>