<?php
require '../../mainconfig.php';
require '../../layouts/header.php';
?>
<div class="row justify-content-center">
    <div class="col-lg-6 col-md-9 col-sm-9">
        <div class="text-center mb-3">
<img src="<?= opt_get('aWNvbi13ZWI=') ?>" alt="LynchStore" width="200" height="200">
</div>
        <h5 class="mt-3 mb-1">Calculator Win-Rate Mobile Legends</h5>
        <small class="">Digunakan untuk menghitung total pertandingan yang harus ditempuh untuk mencapai target winrate yang diinginkan.<br></small><hr>
        <form class="mb-3">
        <div class="mb-1"><label class="mb-1" for="idMatch">Total Pertandingan Anda</label>
            <input type="number" placeholder="Contoh: 351" autofocus="" autocomplete="off" id="tMatch" class="form-control">
        </div>
        <div class="mb-1"><label class="mb-1" for="tWr">Total Win Rate Anda</label>
            <input type="number" placeholder="Contoh: 51.4%" step="any" autocomplete="off" id="tWr" class="form-control">
        </div>
        <div class="mb-1"><label class="mb-1" for="wrReq">Win Rate yang anda
inginkan</label>
            <input type="number" placeholder="Contoh: 70%" step="any" autocomplete="off" id="wrReq" class="form-control">
        </div>
     <div class="row">
<div class="col">
<button class="btn btn-primary d-block w-100" type="button" id="hasil">Hasil</button>
</div>
<div class="col">
<a class="btn btn-primary d-block w-100" href="/id">Order Joki</a>
</div>
</div>
</form>
<span id="resultText" class="text-center d-block"> </span>
</div>
</div>
<script type="text/javascript">
        // Variables
        const tMatch = document.querySelector("#tMatch");
        const tWr = document.querySelector("#tWr");
        const wrReq = document.querySelector("#wrReq");
        const hasil = document.querySelector("#hasil");
        const resultText = document.querySelector("#resultText");

        // Functions
        function res() {
            const resultNum = rumus(tMatch.value, tWr.value, wrReq.value);
            const text =
                `Anda memerlukan sekitar <b>${resultNum}</b> win tanpa lose untuk mendapatkan win rate <b>${wrReq.value}%</b>`;
            resultText.innerHTML = text;
        }

        function rumus(tMatch, tWr, wrReq) {
            let tWin = tMatch * (tWr / 100);
            let tLose = tMatch - tWin;
            let sisaWr = 100 - wrReq;
            let wrResult = 100 / sisaWr;
            let seratusPersen = tLose * wrResult;
            let final = seratusPersen - tMatch;
            return Math.round(final);
        }

        // Main
        window.addEventListener("load", init);

        function init() {
            load();
            eventListener();
        }

        function load() {}

        function eventListener() {
            hasil.addEventListener("click", res);
        }
    </script>
<?php require '../../layouts/footer1.php';?>