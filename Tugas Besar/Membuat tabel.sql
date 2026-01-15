-- 1. Buat Database
CREATE DATABASE KursusCodingDB;
GO

-- Pastikan menggunakan database yang benar
USE KursusCodingDB;
GO

-- ==========================================
-- 1. TABEL MASTER: DATA PESERTA
-- ==========================================
CREATE TABLE MsPeserta (
    PesertaId INT IDENTITY(1,1) PRIMARY KEY,
    NamaLengkap VARCHAR(100) NOT NULL,
    AlamatEmail VARCHAR(100) UNIQUE NOT NULL,
    NomorTelepon VARCHAR(15),
    AlamatDomisili VARCHAR(255),
    TanggalBergabung DATE DEFAULT GETDATE()
);
GO

-- ==========================================
-- 2. TABEL MASTER: DATA INSTRUKTUR
-- ==========================================
CREATE TABLE MsInstruktur (
    InstrukturId INT IDENTITY(1,1) PRIMARY KEY,
    NamaInstruktur VARCHAR(100) NOT NULL,
    KeahlianUtama VARCHAR(100),
    AlamatEmail VARCHAR(100) UNIQUE
);
GO

-- ==========================================
-- 3. TABEL MASTER: DATA KURSUS (PRODUK)
-- ==========================================
CREATE TABLE MsKursus (
    KursusId INT IDENTITY(1,1) PRIMARY KEY,
    NamaMateri VARCHAR(100) NOT NULL,
    DeskripsiSingkat TEXT,
    HargaKursus MONEY NOT NULL,
    TotalDurasiJam INT -- Total jam pertemuan
);
GO

-- ==========================================
-- 4. TABEL TRANSAKSI: KELAS (JADWAL/BATCH)
-- Menghubungkan Kursus dengan Instruktur
-- ==========================================
CREATE TABLE TrKelas (
    KelasId INT IDENTITY(1,1) PRIMARY KEY,
    NamaBatchKelas VARCHAR(50) NOT NULL, -- Contoh: Batch 1 Web Dev
    KursusId INT FOREIGN KEY REFERENCES MsKursus(KursusId),
    InstrukturId INT FOREIGN KEY REFERENCES MsInstruktur(InstrukturId),
    TanggalMulai DATE,
    TanggalSelesai DATE,
    KuotaMaksimal INT DEFAULT 20
);
GO

-- ==========================================
-- 5. TABEL TRANSAKSI: PENDAFTARAN (ENROLLMENT)
-- Menghubungkan Peserta dengan Kelas yang dipilih
-- ==========================================
CREATE TABLE TrPendaftaran (
    PendaftaranId INT IDENTITY(1,1) PRIMARY KEY,
    NomorRegistrasi VARCHAR(20) UNIQUE, -- Contoh: REG2024001
    PesertaId INT FOREIGN KEY REFERENCES MsPeserta(PesertaId),
    KelasId INT FOREIGN KEY REFERENCES TrKelas(KelasId),
    TanggalTransaksi DATETIME DEFAULT GETDATE(),
    StatusPembayaran VARCHAR(20) CHECK (StatusPembayaran IN ('Lunas', 'Belum Lunas', 'Cicilan'))
);
GO