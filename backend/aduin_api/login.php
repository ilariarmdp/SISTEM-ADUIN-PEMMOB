<?php
require 'koneksi.php';

if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    http_response_code(405);
    echo json_encode(['sukses' => false, 'pesan' => 'Gunakan metode POST']);
    exit;
}

$username = trim($_POST['username'] ?? '');
$password = $_POST['password'] ?? '';

if ($username === '' || $password === '') {
    echo json_encode(['sukses' => false, 'pesan' => 'Username dan kata sandi wajib diisi']);
    exit;
}

$sql = 'SELECT p.id_pengguna, p.username, p.nama, p.peran, p.email,
               p.angkatan, p.id_prodi, p.id_fakultas,
               pr.nama_prodi, f.nama_fakultas
        FROM pengguna p
        JOIN fakultas f ON f.id_fakultas = p.id_fakultas
        LEFT JOIN prodi pr ON pr.id_prodi = p.id_prodi
        WHERE p.username = ? AND p.password = SHA2(?, 256)';

$stmt = $koneksi->prepare($sql);
$stmt->bind_param('ss', $username, $password);
$stmt->execute();
$user = $stmt->get_result()->fetch_assoc();

if (!$user) {
    echo json_encode(['sukses' => false, 'pesan' => 'Username atau kata sandi salah']);
    exit;
}

echo json_encode(['sukses' => true, 'pengguna' => $user]);