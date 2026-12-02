<?php
require 'koneksi.php';

$hasil = $koneksi->query('SELECT nama_kategori FROM kategori');
$data = [];
while ($baris = $hasil->fetch_assoc()) {
    $data[] = $baris['nama_kategori'];
}

echo json_encode(['sukses' => true, 'kategori' => $data]);