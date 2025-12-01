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