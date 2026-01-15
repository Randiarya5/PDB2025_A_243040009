USE KursusCodingDB;
GO

-- ======================================================
-- 1. PERSIAPAN TABEL LOG AUDIT
-- ======================================================
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'LogPerubahanHarga')
BEGIN
    CREATE TABLE LogPerubahanHarga (
        LogId INT IDENTITY(1,1) PRIMARY KEY,
        KursusId INT,
        NamaMateri VARCHAR(100),
        HargaLama MONEY,
        HargaBaru MONEY,
        WaktuPerubahan DATETIME DEFAULT GETDATE(),
        UserPengubah VARCHAR(100) DEFAULT SYSTEM_USER
    );
END
GO

-- ======================================================
-- 2. TRIGGER 1: AUDIT TRAIL HARGA (Log History)
-- Mencatat setiap perubahan harga ke tabel Log
-- ======================================================
CREATE OR ALTER TRIGGER TrgAuditHargaKursus
ON MsKursus
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    -- Hanya jalan jika kolom HargaKursus yang diubah
    IF UPDATE(HargaKursus)
    BEGIN
        INSERT INTO LogPerubahanHarga (KursusId, NamaMateri, HargaLama, HargaBaru)
        SELECT 
            d.KursusId, 
            d.NamaMateri, 
            d.HargaKursus, -- Ambil harga lama dari tabel 'deleted'
            i.HargaKursus  -- Ambil harga baru dari tabel 'inserted'
        FROM deleted d
        JOIN inserted i ON d.KursusId = i.KursusId
        -- Opsional: Hanya catat jika harganya benar-benar beda
        WHERE d.HargaKursus <> i.HargaKursus; 

        PRINT 'INFO: Perubahan harga kursus telah tercatat di Log System.';
    END
END;
GO

-- ======================================================
-- 3. TRIGGER 2: SAFETY DELETE (Proteksi Data)
-- Mencegah penghapusan Instruktur yang masih punya kelas
-- Menggunakan INSTEAD OF agar pesan error kita yang muncul duluan
-- ======================================================
CREATE OR ALTER TRIGGER TrgCegahHapusInstruktur
ON MsInstruktur
INSTEAD OF DELETE
AS
BEGIN
    SET NOCOUNT ON;

    -- Cek 1: Apakah instruktur yang mau dihapus ada di jadwal kelas?
    IF EXISTS (
        SELECT 1 
        FROM deleted d
        JOIN TrKelas k ON d.InstrukturId = k.InstrukturId
    )
    BEGIN
        -- KONDISI GAGAL: Munculkan Pesan Error Custom
        RAISERROR ('GAGAL: Instruktur tidak dapat dihapus karena masih mengajar di kelas aktif.', 16, 1);
    END
    ELSE
    BEGIN
        -- KONDISI SUKSES: Lakukan penghapusan manual
        DELETE FROM MsInstruktur 
        WHERE InstrukturId IN (SELECT InstrukturId FROM deleted);
        
        PRINT 'SUKSES: Data Instruktur berhasil dihapus.';
    END
END;
GO

-- ======================================================
-- 4. PENGUJIAN (TESTING SCRIPT)
-- ======================================================

-- Ubah harga kursus (Misal ID 1 dinaikkan jadi 10 Juta)
-- Ini akan otomatis memicu trigger 'TrgAuditHargaKursus'
UPDATE MsKursus 
SET HargaKursus = 10000000 
WHERE KursusId = 1;

-- Cek hasilnya di tabel Log
SELECT * FROM LogPerubahanHarga;

-- Coba hapus instruktur yang masih punya jadwal kelas
-- Ini akan memicu trigger 'TrgCegahHapusInstruktur'
DELETE FROM MsInstruktur 
WHERE InstrukturId = 1;