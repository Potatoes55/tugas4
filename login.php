<?php  session_start(); ?>
<title>login</title>
<style> label {
    display: block;
}
</style>

<?php include 'koneksi.php';

    if( isset($_POST['login'])) {
        $username = mysqli_real_escape_string($koneksi,$_POST['username']);
        $pass = mysqli_real_escape_string($koneksi,$_POST['password']);

         $sql = mysqli_query($koneksi,"SELECT * FROM users WHERE user_id = '$username'");

         

            $cek=mysqli_fetch_assoc($sql);
            if($cek && password_verify($pass, $cek['pass'])){

                $_SESSION["login"] = $cek['user_id'];
                $_SESSION["role"] = $cek['role'];


                if($cek['role'] == 'admin') {
                    header("location: perkuliahan.php");
                } elseif ($cek['role'] == 'mahasiswa'){
                    header("location: mahasiswa.php");
                    
                } elseif (
                    $cek['role'] == 'dosen') {
                        header("location: dosen2.php");   
                } 
                 else {
                    echo"<script>alert('tidak ada data')</script>";
                }

                
                exit;
            }
            $error = true;

         }
         
    

?>


<h3>silahkan login</h3>
<?php if (isset($error)) : ?>
    <p style="color: red; font-style:italic">usename / password salah</p>
   
   <?php endif; ?>

<form method="POST">
    <ul>
        <li>
            <label for="username">username : </label>
            <input type="text" name="username" id="username" autocomplete="off">
        </li>
        <li>
            <label for="password">password : </label>
            <input type="password" name="password" id="password" autocomplete="off">
        </li>
       
        <li>
            <button type="submit" name="login">login!</button>
        </li>
    </ul>
</form>
<p>belum punya akun?</p>
<a href="registrasi.php">register</a>