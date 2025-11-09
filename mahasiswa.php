<?php include "koneksi.php";

session_start(); 
if ( !isset($_SESSION["role"]) || $_SESSION["role"] != "mahasiswa"){
    header("location: login.php");
    exit;
}

?>
<h6>hi,<?=$_SESSION['login']; ?>!</h6>
<a href="logout.php">logout</a>
<?php 
    $mhs =$_SESSION["login"];
        $query=" SELECT *
            FROM mhs
            JOIN perkuliahan ON mhs.nim = perkuliahan.nim
            JOIN dosen ON dosen.id_dosen = perkuliahan.id_dosen
            JOIN matkul ON matkul.kode_mk = perkuliahan.kode_mk
            WHERE mhs.nim = '$mhs'";
        $result=mysqli_query($koneksi,$query);
    $nama =mysqli_fetch_assoc($result);

    if (isset($_POST['cari'])) {
    $cari = mysqli_real_escape_string($koneksi, $_POST['keyword']); 

    if ($cari != '') {
        $query = "
            SELECT * FROM mhs
            JOIN perkuliahan ON mhs.nim = perkuliahan.nim
            JOIN dosen ON dosen.id_dosen = perkuliahan.id_dosen
            JOIN matkul ON matkul.kode_mk = perkuliahan.kode_mk
            WHERE mhs.nim = '$mhs'
            AND ( dosen.nama_dosen LIKE '%$cari%'
               OR mhs.nama_mhs LIKE '%$cari%'
               OR matkul.nama_mk LIKE '%$cari%'
        )";
        $result = mysqli_query($koneksi, $query);
    }
}

 ?>

 <form method="POST" >
    <input type="text" name="keyword" placeholder="masukan keyword pencarian.." autocomplete="off">
    <button type="submit" name="cari">cari</button>
</form>

<h3>tampil data <?= ($nama['nama_mhs']) ?> </h3>

<table border="1" cellpadding="5" cellspacing="0">
    <tr> 
        <th>nama mhs</th>
        <th>nama matkul</th>
        <th>nama dosen</th>
    </tr>
<?php $result=mysqli_query($koneksi,$query);
     if($result && mysqli_num_rows($result) > 0 ) : ?>

    <?php while ($ambil =mysqli_fetch_assoc($result)) : ?>
        <tr>
            <td><?="{$ambil['nama_mhs']}"?></td>
            <td><?="{$ambil['nama_mk']}"?></td>
            <td><?="{$ambil['nama_dosen']}"?></td>
        </tr>

    <?php endwhile ; ?>
    <?php endif; ?>
</table>

