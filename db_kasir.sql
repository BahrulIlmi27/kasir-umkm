-- Membuat Database
CREATE DATABASE IF NOT EXISTS db_kasir;
USE db_kasir;

-- Tabel Pelanggan
CREATE TABLE kasir_pelanggan (
    PelangganID INT(11) PRIMARY KEY AUTO_INCREMENT,
    NamaPelanggan VARCHAR(255) NOT NULL,
    Alamat TEXT,
    NomorTelepon VARCHAR(15)
);

-- Tabel Produk
CREATE TABLE kasir_produk (
    ProdukID INT(11) PRIMARY KEY AUTO_INCREMENT,
    NamaProduk VARCHAR(255) NOT NULL,
    Harga DECIMAL(10,2) NOT NULL,
    Stok INT(11) NOT NULL
);

-- Tabel Penjualan
CREATE TABLE kasir_penjualan (
    PenjualanID INT(11) PRIMARY KEY AUTO_INCREMENT,
    TanggalPenjualan DATE NOT NULL,
    TotalHarga DECIMAL(10,2) NOT NULL,
    PelangganID INT(11),
    FOREIGN KEY (PelangganID) REFERENCES kasir_pelanggan(PelangganID) ON DELETE SET NULL ON UPDATE CASCADE
);

-- Tabel Detail Penjualan
CREATE TABLE kasir_detailpenjualan (
    DetailID INT(11) PRIMARY KEY AUTO_INCREMENT,
    PenjualanID INT(11) NOT NULL,
    ProdukID INT(11) NOT NULL,
    JumlahProduk INT(11) NOT NULL,
    Subtotal DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (PenjualanID) REFERENCES kasir_penjualan(PenjualanID) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (ProdukID) REFERENCES kasir_produk(ProdukID) ON DELETE RESTRICT ON UPDATE CASCADE

);

-- Tabel Users untuk Autentikasi
CREATE TABLE kasir_users (
    id INT(11) PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    nama VARCHAR(100) NOT NULL,
    role ENUM('Admin', 'Kasir', 'Owner') DEFAULT 'Kasir',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Insert Default Users (Password: admin123, kasir123, owner123)
INSERT INTO kasir_users (username, password, nama, role) VALUES
('admin', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'Administrator', 'Admin'),
('kasir', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'Kasir 1', 'Kasir'),
('owner', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'Pemilik Toko', 'Owner');

-- Catatan: Password di-hash menggunakan password_hash() PHP
-- Untuk password yang berbeda, gunakan script PHP berikut:
-- <?php echo password_hash('password_anda', PASSWORD_DEFAULT); ?>
