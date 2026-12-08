<?php
include 'koneksi.php';

$id = isset($_GET['id']) ? (int)$_GET['id'] : 0;

$stmt = mysqli_prepare($koneksi, "SELECT * FROM tb_menu_mbg WHERE id_menu = ?");
mysqli_stmt_bind_param($stmt, 'i', $id);
mysqli_stmt_execute($stmt);
$result = mysqli_stmt_get_result($stmt);
$menu   = mysqli_fetch_assoc($result);

if (!$menu) {
    die("Data menu MBG tidak ditemukan.");
}

$error     = "";
$tanggal   = $menu['tanggal'];
$nama_menu = $menu['nama_menu'];

if (isset($_POST['ubah'])) {
    $tanggal   = trim($_POST['tanggal']);
    $nama_menu = trim($_POST['nama_menu']);

    $d = DateTime::createFromFormat('Y-m-d', $tanggal);
    $tanggal_valid = $d && $d->format('Y-m-d') === $tanggal;

    if (empty($tanggal) || $nama_menu === '') {
        $error = "Semua kolom wajib diisi!";
    } elseif (!$tanggal_valid) {
        $error = "Format tanggal tidak valid!";
    } elseif (mb_strlen($nama_menu) > 150) {
        $error = "Nama menu maksimal 150 karakter!";
    } else {
        $stmt_update = mysqli_prepare($koneksi, "UPDATE tb_menu_mbg SET tanggal = ?, nama_menu = ? WHERE id_menu = ?");
        mysqli_stmt_bind_param($stmt_update, 'ssi', $tanggal, $nama_menu, $id);

        if (mysqli_stmt_execute($stmt_update)) {
            header("Location: tampilMenuMbg.php");
            exit();
        } else {
            $error = "Gagal memperbarui menu MBG!";
        }
    }
}
?>
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Menu MBG</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="min-h-screen bg-blue-50 flex items-center justify-center p-4">
    <div class="w-full max-w-md bg-white rounded-2xl shadow-lg p-8">
        <h1 class="text-2xl font-bold text-blue-700 text-center mb-6">Edit Menu MBG</h1>

        <?php if ($error): ?>
            <div class="mb-4 rounded-lg bg-red-100 text-red-700 px-4 py-3 text-sm">
                <?= htmlspecialchars($error) ?>
            </div>
        <?php endif; ?>

        <form method="POST" class="space-y-4">
            <div>
                <label class="block text-sm font-medium text-blue-900 mb-1">Tanggal</label>
                <input type="date" name="tanggal" value="<?= htmlspecialchars($tanggal) ?>" required
                    class="w-full rounded-lg border border-blue-200 px-3 py-2 focus:outline-none focus:ring-2 focus:ring-blue-500">
            </div>
            <div>
                <label class="block text-sm font-medium text-blue-900 mb-1">Nama Menu</label>
                <input type="text" name="nama_menu" value="<?= htmlspecialchars($nama_menu) ?>"
                    maxlength="150" required
                    class="w-full rounded-lg border border-blue-200 px-3 py-2 focus:outline-none focus:ring-2 focus:ring-blue-500">
            </div>
            <div class="flex gap-3 pt-2">
                <button type="submit" name="ubah"
                    class="flex-1 bg-blue-600 hover:bg-blue-700 text-white font-semibold py-2.5 rounded-lg transition">
                    Simpan Perubahan
                </button>
                <a href="tampilMenuMbg.php"
                    class="flex-1 text-center bg-blue-100 hover:bg-blue-200 text-blue-700 font-semibold py-2.5 rounded-lg transition">
                    Batal
                </a>
            </div>
        </form>
    </div>
</body>
</html>
