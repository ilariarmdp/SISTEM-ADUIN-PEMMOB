<?php
header('Content-Type: application/json; charset=utf-8');

$host = 'localhost';
$user = 'root';
$pass = '';
$db   = 'aduin';

$koneksi = new mysqli($host, $user, $pass, $db);

if ($koneksi->connect_error) {
    http_response_code(500);
    echo json_encode(['sukses' => false, 'pesan' => 'Koneksi database gagal']);
    exit;
}

$koneksi->set_charset('utf8mb4');