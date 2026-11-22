<?php
require '../../mainconfig.php';
require '../../layouts/header.php';
?>
<style>
 
        .slidecontainer {
            width: 100%;
        }

        .slider {
            -webkit-appearance: none;
            width: 100%;
            height: 25px;
            background: #0d47a1;
            outline: none;
            opacity: 0.7;
            -webkit-transition: .2s;
            transition: opacity .2s;
            border-radius: 12px;
        }

        .slider:hover {
            opacity: 1;
        }

        .slider::-webkit-slider-thumb {
            -webkit-appearance: none;
            appearance: none;
            width: 25px;
            height: 25px;
            background: #FFFF00;
            cursor: pointer;
            border-radius: 12px;
        }

        .slider::-moz-range-thumb {
            width: 25px;
            height: 25px;
            background: #000000;
            cursor: pointer;
        }

    
</style>
<div class="row my-5">
<div class="col-sm-5 col-12 mb-5">
<img src="<?= opt_get('aWNvbi13ZWI=') ?>" alt="LynchStore" width="200" height="200">
<h5 class="mt-3 mb-1">Kalkulator Zodiac</h5>
<small class=>Kalkulator Zodiac ini berfungsi untuk mengetahui total maksimal diamond yang kamu
butuhkan untuk mendapatkan skin Zodiac.<br></small>
</div>
<div class="col-sm-7 col-12">
<form method="post" target="">
<div class="row">
<h5 class="mb-2">Geser Sesuai Point Zodiac Anda</h5>
<div class="col-12 col-lg-8 mb-5">
<div class="slidecontainer">
<span>
<span>Star Point Anda : </span>
</span> <span id="f" style="font-weight:bold;color:#30cdf8">50</span><br>
<input type="range" min="0" max="99" value="50" name="sld6" class="slider" id="slider" onchange="show_value2(this.value)">
<span>Membutuhkan Maksimal : </span><span id="slider_value2" style="font-weight:bold;"></span>
<i class="fas fa-gem" style="color: #00c8c8"></i><br>
</div>
<br>
<a href="<?= base_url();?>id/games/mobile-legends" class="btn btn-primary px-4 py-2 border">Klik Untuk Membeli Diamond
</a>
</div>
</div>
</form>
</div>
</div>
<script type="text/javascript">
    
        function show_value2(x) {

            if (x < 90) {
                yz = Math.ceil((2000 - x * 20) * 850 / 1000);
            }

            if (x > 89) {
                yz = Math.ceil((2000 - x * 20));
            }

            document.getElementById("slider_value2").innerHTML = yz;

        }
    
        var slideCol = document.getElementById("slider");
        var y = document.getElementById("f");
        y.innerHTML = slideCol.value;

        slideCol.oninput = function() {
            y.innerHTML = this.value;
        }
    
</script>
<?php require '../../layouts/footer1.php';?>