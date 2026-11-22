<?php
require_once '../mainconfig.php';
    $search = $_GET['games'];
    $test = $db->query("SELECT * FROM games_guest WHERE name LIKE '%".$search."%'");
require_once '../layouts/header.php';
?>
                    <div class="row justify-content-center">
                        <div class="col-xl-8 col-lg-10 col-md-12 text-center">
                            <div class="alert alert-primary p-1">
                                Menampilkan hasil pencarian : <?= $search; ?>
                            </div>
                        </div>
                    <div class="col-xl-8 col-lg-10 col-md-12">
                    <?php if($test->num_rows == 0):?>
                <div class="alert alert-danger p-1">Pencarian Tidak Ditemukan</div>
                <?php else:?>
                <?php
                while($fetch_games = $test->fetch_assoc()):
                ?>
                <div class="daftar-games">
                <div class="card ml-0 mr-0">
                <div class="card-body p-0">
                    <a href="<?= base_url(); ?>id/games/<?= $fetch_games['slug']; ?>">
                        <img src="/assets/games/<?= $fetch_games['img']; ?>" class="mt-0">
                        <div class="clip-path"></div>
                        <small class="cg-4-title text-sm"><?= $fetch_games['name']; ?></small>
                    </a>
                    </div>
                </div>
                </div>
                <?php endwhile; ?>
                <?php endif;?>
            </div>
            </div>
<?php include '../layouts/footer1.php';?>