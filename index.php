<?php
include "koneksi.php";

// Mengambil data mata kuliah
$query = mysqli_query($koneksi, "SELECT * FROM matakuliah ORDER BY semester ASC, kode_mk ASC");
?>

<!DOCTYPE html>
<html>
<head>
    <title>Data Mata Kuliah</title>
</head>
<body>

<h2>DAFTAR DATA MATA KULIAH</h2>

<table border="1" cellpadding="10" cellspacing="0">
    <tr>
        <th>No</th>
        <th>Kode MK</th>
        <th>Nama Mata Kuliah</th>
        <th>SKS</th>
        <th>Semester</th>
        <th>Jenis</th>
        <th>Dosen Pengampu</th>
    </tr>

    <?php
    $no = 1;
    while ($row = mysqli_fetch_assoc($query)) {
    ?>
    <tr>
        <td><?php echo $no++; ?></td>
        <td><?php echo htmlspecialchars($row['kode_mk']); ?></td>
        <td><?php echo htmlspecialchars($row['nama_mk']); ?></td>
        <td><?php echo $row['sks']; ?></td>
        <td><?php echo $row['semester']; ?></td>
        <td><?php echo htmlspecialchars($row['jenis']); ?></td>
        <td><?php echo htmlspecialchars($row['dosen_pengampu']); ?></td>
    </tr>
    <?php } ?>

</table>
<?php
$total = mysqli_query($koneksi, "SELECT SUM(sks) AS total_sks FROM matakuliah");
$data_total = mysqli_fetch_assoc($total);
?>

<h3>Total Seluruh SKS: <?php echo $data_total['total_sks']; ?></h3>

</body>
</html>