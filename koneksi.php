<?php
$host = "localhost";
$user = "root";
$pass = "";
$db   = "db_pratikum";

$koneksi = mysqli_connect($host, $user, $pass, $db);

if (!$koneksi) {
    die("Koneksi gagal: " . mysqli_connect_error());
}

echo "Koneksi database berhasil!";
?>