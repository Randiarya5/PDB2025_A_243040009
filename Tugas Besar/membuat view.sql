USE KursusCodingDB;
GO

-- =================================================================
-- A. 5 VIEW DENGAN FUNGSI AGREGASI (SUM, COUNT, MIN, MAX, AVG)
-- =================================================================

-- 1. View Total Pendapatan Potensial Per Materi Kursus
CREATE OR ALTER VIEW VwTotalPendapatanPerMateri AS
SELECT 
    mk.NamaMateri,
    COUNT(tp.PendaftaranId) AS TotalPendaftar,
    mk.HargaKursus AS HargaSatuan,
    (COUNT(tp.PendaftaranId) * mk.HargaKursus) AS TotalPendapatan
FROM MsKursus mk
JOIN TrKelas tk ON mk.KursusId = tk.KursusId
LEFT JOIN TrPendaftaran tp ON tk.KelasId = tp.KelasId
GROUP BY mk.NamaMateri, mk.HargaKursus;
GO

-- 2. View Kepadatan Kelas (Jumlah Peserta vs Kuota)
CREATE OR ALTER VIEW VwKepadatanKelas AS
SELECT 
    tk.NamaBatchKelas,
    mi.NamaInstruktur,
    tk.KuotaMaksimal,
    COUNT(tp.PendaftaranId) AS JumlahTerisi,
    (tk.KuotaMaksimal - COUNT(tp.PendaftaranId)) AS SisaKuota
FROM TrKelas tk
JOIN MsInstruktur mi ON tk.InstrukturId = mi.InstrukturId
LEFT JOIN TrPendaftaran tp ON tk.KelasId = tp.KelasId
GROUP BY tk.NamaBatchKelas, mi.NamaInstruktur, tk.KuotaMaksimal;
GO

-- 3. View Statistik Harga Kursus
CREATE OR ALTER VIEW VwStatistikHargaKursus AS
SELECT 
    MIN(HargaKursus) AS HargaTermurah,
    MAX(HargaKursus) AS HargaTermahal,
    AVG(HargaKursus) AS RataRataHarga,
    COUNT(KursusId) AS JumlahVarianKursus
FROM MsKursus;
GO

-- 4. View Rekapitulasi Status Pembayaran
CREATE OR ALTER VIEW VwRekapStatusPembayaran AS
SELECT 
    StatusPembayaran,
    COUNT(PendaftaranId) AS JumlahTransaksi
FROM TrPendaftaran
GROUP BY StatusPembayaran;
GO

-- 5. View Beban Kerja Instruktur
CREATE OR ALTER VIEW VwBebanKerjaInstruktur AS
SELECT 
    mi.NamaInstruktur,
    mi.KeahlianUtama,
    COUNT(tk.KelasId) AS JumlahKelasDiampu
FROM MsInstruktur mi
LEFT JOIN TrKelas tk ON mi.InstrukturId = tk.InstrukturId
GROUP BY mi.NamaInstruktur, mi.KeahlianUtama;
GO


-- =================================================================
-- B. 5 VIEW DENGAN OPERASI JOIN (MENGHUBUNGKAN TABEL)
-- =================================================================

-- 6. View Detail Pendaftaran Lengkap
CREATE OR ALTER VIEW VwDetailPendaftaranLengkap AS
SELECT 
    tp.NomorRegistrasi,
    mp.NamaLengkap AS NamaPeserta,
    tk.NamaBatchKelas,
    mk.NamaMateri,
    mi.NamaInstruktur,
    tp.StatusPembayaran,
    tp.TanggalTransaksi
FROM TrPendaftaran tp
JOIN MsPeserta mp ON tp.PesertaId = mp.PesertaId
JOIN TrKelas tk ON tp.KelasId = tk.KelasId
JOIN MsKursus mk ON tk.KursusId = mk.KursusId
JOIN MsInstruktur mi ON tk.InstrukturId = mi.InstrukturId;
GO

-- 7. View Invoice Tagihan Siswa
CREATE OR ALTER VIEW VwInvoiceSiswa AS
SELECT 
    tp.NomorRegistrasi,
    mp.NamaLengkap,
    mk.NamaMateri,
    tk.NamaBatchKelas,
    mk.HargaKursus AS TotalTagihan,
    tp.StatusPembayaran
FROM TrPendaftaran tp
JOIN MsPeserta mp ON tp.PesertaId = mp.PesertaId
JOIN TrKelas tk ON tp.KelasId = tk.KelasId
JOIN MsKursus mk ON tk.KursusId = mk.KursusId;
GO

-- 8. View Daftar Absensi Kelas
CREATE OR ALTER VIEW VwDaftarAbsensi AS
SELECT 
    tk.NamaBatchKelas,
    mp.NamaLengkap AS NamaSiswa,
    mp.NomorTelepon,
    mp.AlamatEmail
FROM TrPendaftaran tp
JOIN MsPeserta mp ON tp.PesertaId = mp.PesertaId
JOIN TrKelas tk ON tp.KelasId = tk.KelasId;
GO

-- 9. View Katalog Jadwal Aktif
CREATE OR ALTER VIEW VwKatalogJadwalAktif AS
SELECT 
    mk.NamaMateri,
    mk.DeskripsiSingkat,
    tk.NamaBatchKelas,
    tk.TanggalMulai,
    tk.TanggalSelesai,
    mi.NamaInstruktur
FROM MsKursus mk
JOIN TrKelas tk ON mk.KursusId = tk.KursusId
JOIN MsInstruktur mi ON tk.InstrukturId = mi.InstrukturId;
GO

-- 10. View Kontak Instruktur Per Kelas
CREATE OR ALTER VIEW VwKontakInstrukturKelas AS
SELECT 
    tk.NamaBatchKelas,
    mi.NamaInstruktur,
    mi.AlamatEmail,
    mi.KeahlianUtama
FROM TrKelas tk
JOIN MsInstruktur mi ON tk.InstrukturId = mi.InstrukturId;
GO


-- =================================================================
-- C. 5 VIEW BEBAS (FILTER KHUSUS / LOGIKA BISNIS)
-- =================================================================

-- 11. View Kursus Premium (High Value)
CREATE OR ALTER VIEW VwKursusPremium AS
SELECT 
    NamaMateri,
    HargaKursus,
    TotalDurasiJam
FROM MsKursus
WHERE HargaKursus >= 4000000;
GO

-- 12. View Daftar Penunggak (Debt Collector List)
CREATE OR ALTER VIEW VwDaftarPenunggak AS
SELECT 
    mp.NamaLengkap,
    mp.NomorTelepon,
    tp.NomorRegistrasi,
    tp.StatusPembayaran
FROM MsPeserta mp
JOIN TrPendaftaran tp ON mp.PesertaId = tp.PesertaId
WHERE tp.StatusPembayaran IN ('Belum Lunas', 'Cicilan');
GO

-- 13. View Peserta Domisili Jakarta
CREATE OR ALTER VIEW VwPesertaJakarta AS
SELECT 
    NamaLengkap,
    AlamatDomisili,
    AlamatEmail
FROM MsPeserta
WHERE AlamatDomisili LIKE '%Jakarta%';
GO

-- 14. View Kursus Singkat (Intensif)
CREATE OR ALTER VIEW VwKursusSingkat AS
SELECT 
    NamaMateri,
    TotalDurasiJam,
    HargaKursus
FROM MsKursus
WHERE TotalDurasiJam < 20;
GO

-- 15. View Instruktur Spesialis Web
CREATE OR ALTER VIEW VwInstrukturWeb AS
SELECT 
    NamaInstruktur,
    KeahlianUtama,
    AlamatEmail
FROM MsInstruktur
WHERE KeahlianUtama LIKE '%Web%' 
   OR KeahlianUtama LIKE '%Front%' 
   OR KeahlianUtama LIKE '%Back%'
   OR KeahlianUtama LIKE '%PHP%'
   OR KeahlianUtama LIKE '%Java%';
GO

-- 1. Melihat total potensi pendapatan per materi kursus
SELECT * FROM VwTotalPendapatanPerMateri;

-- 2. Melihat jumlah peserta dan sisa kuota per kelas
SELECT * FROM VwKepadatanKelas;

-- 3. Statistik harga termurah, termahal, dan rata-rata
SELECT * FROM VwStatistikHargaKursus;

-- 4. Rekap jumlah transaksi lunas vs belum lunas
SELECT * FROM VwRekapStatusPembayaran;

-- 5. Jumlah kelas yang dipegang setiap instruktur
SELECT * FROM VwBebanKerjaInstruktur;

-- 6. Data gabungan lengkap (Peserta, Kelas, Instruktur)
SELECT * FROM VwDetailPendaftaranLengkap;

-- 7. Menampilkan detail tagihan dan status bayar per siswa
SELECT * FROM VwInvoiceSiswa;

-- 8. Daftar nama siswa per kelas untuk keperluan absensi
SELECT * FROM VwDaftarAbsensi;

-- 9. Informasi jadwal kelas yang sedang dibuka pendaftarannya
SELECT * FROM VwKatalogJadwalAktif;

-- 10. Data kontak instruktur yang mengajar di kelas tertentu
SELECT * FROM VwKontakInstrukturKelas;

-- 11. Menampilkan daftar kursus dengan harga tinggi (> 4 Juta)
SELECT * FROM VwKursusPremium;

-- 12. Daftar siswa yang status pembayarannya belum lunas
SELECT * FROM VwDaftarPenunggak;

-- 13. Filter data peserta yang berdomisili di wilayah Jakarta
SELECT * FROM VwPesertaJakarta;

-- 14. Menampilkan kursus dengan durasi pendek (< 20 Jam)
SELECT * FROM VwKursusSingkat;

-- 15. Daftar instruktur spesialis bidang Web Development
SELECT * FROM VwInstrukturWeb;