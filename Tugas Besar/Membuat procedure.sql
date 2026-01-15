USE KursusCodingDB;
GO

-- =============================================
-- 1. PROCEDURE: PENDAFTARAN KELAS
-- =============================================
CREATE OR ALTER PROCEDURE SpRegistrasiKelas
    @NomorRegistrasi VARCHAR(20),
    @PesertaId INT,
    @KelasId INT,
    @StatusPembayaran VARCHAR(20)
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @Terisi INT;
    DECLARE @BatasKuota INT;
    DECLARE @NamaBatch VARCHAR(50);

    -- Cek 1: Apakah Nomor Registrasi sudah dipakai?
    IF EXISTS (SELECT 1 FROM TrPendaftaran WHERE NomorRegistrasi = @NomorRegistrasi)
    BEGIN
        PRINT 'GAGAL: Nomor Registrasi ' + @NomorRegistrasi + ' sudah terdaftar.';
        RETURN; 
    END

    -- Cek 2: Ambil data kuota
    SELECT 
        @BatasKuota = KuotaMaksimal,
        @NamaBatch = NamaBatchKelas
    FROM TrKelas 
    WHERE KelasId = @KelasId;

    -- Cek 3: Hitung jumlah pendaftar saat ini
    SELECT @Terisi = COUNT(*) 
    FROM TrPendaftaran 
    WHERE KelasId = @KelasId;

    -- Logika Validasi Kuota
    IF (@Terisi >= @BatasKuota)
    BEGIN
        PRINT 'GAGAL: Mohon maaf, kuota untuk ' + @NamaBatch + ' sudah penuh.';
    END
    ELSE
    BEGIN
        INSERT INTO TrPendaftaran (NomorRegistrasi, PesertaId, KelasId, StatusPembayaran, TanggalTransaksi)
        VALUES (@NomorRegistrasi, @PesertaId, @KelasId, @StatusPembayaran, GETDATE());
        
        PRINT 'SUKSES: Pendaftaran berhasil disimpan.';
    END
END;
GO

-- =============================================
-- 2. PROCEDURE: UPDATE STATUS BAYAR
-- =============================================
CREATE OR ALTER PROCEDURE SpUpdateStatusBayar
    @NomorRegistrasi VARCHAR(20),
    @StatusNew VARCHAR(20)
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (SELECT 1 FROM TrPendaftaran WHERE NomorRegistrasi = @NomorRegistrasi)
    BEGIN
        UPDATE TrPendaftaran
        SET StatusPembayaran = @StatusNew
        WHERE NomorRegistrasi = @NomorRegistrasi;

        PRINT 'BERHASIL: Status pembayaran ' + @NomorRegistrasi + ' telah diubah menjadi ' + @StatusNew;
    END
    ELSE
    BEGIN
        PRINT 'ERROR: Nomor Registrasi tidak ditemukan.';
    END
END;
GO

-- =============================================
-- 3. PROCEDURE: RIWAYAT SISWA
-- =============================================
CREATE OR ALTER PROCEDURE SpCekRiwayatSiswa
    @TargetPesertaId INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT 
        mp.NamaLengkap,
        mk.NamaMateri,
        tk.NamaBatchKelas,
        tk.TanggalMulai,
        tp.StatusPembayaran,
        tp.TanggalTransaksi AS TanggalDaftar,
        mi.NamaInstruktur
    FROM TrPendaftaran tp
    JOIN MsPeserta mp ON tp.PesertaId = mp.PesertaId
    JOIN TrKelas tk ON tp.KelasId = tk.KelasId
    JOIN MsKursus mk ON tk.KursusId = mk.KursusId
    JOIN MsInstruktur mi ON tk.InstrukturId = mi.InstrukturId
    WHERE mp.PesertaId = @TargetPesertaId
    ORDER BY tk.TanggalMulai DESC;
END;
GO

-- 1. Jalankan Pendaftaran
EXEC SpRegistrasiKelas 
    @NomorRegistrasi = 'REG-FINAL-001', 
    @PesertaId = 1, 
    @KelasId = 1, 
    @StatusPembayaran = 'Cicilan';

-- 2. Cek apakah masuk tabel?
SELECT * FROM TrPendaftaran WHERE NomorRegistrasi = 'REG-FINAL-001';

-- 1. Jalankan Update
EXEC SpUpdateStatusBayar 
    @NomorRegistrasi = 'REG-FINAL-001', 
    @StatusNew = 'Lunas';

-- 2. Cek apakah berubah?
SELECT * FROM TrPendaftaran WHERE NomorRegistrasi = 'REG-FINAL-001';

EXEC SpCekRiwayatSiswa 
    @TargetPesertaId = 1;