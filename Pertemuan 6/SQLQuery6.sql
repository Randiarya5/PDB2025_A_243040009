USE KampusDB;

--View
--Menampilkan daftar ruangan
CREATE OR ALTER VIEW vw_Ruangan
AS
SELECT 
	KodeRuangan,
	Gedung,
	Kapasitas
FROM Ruangan;

SELECT * FROM vw_Ruangan;

--VIEW JUMLAH MAHASISWA PER PRODI
CREATE OR ALTER VIEW vw_JumlahMahasiswaPerpProdi
AS
SELECT
	Prodi,
	COUNT(*) AS JumlahMahasiswa
FROM Mahasiswa
GROUP BY Prodi;

SELECT * FROM vw_JumlahMahasiswaPerpProdi;

CREATE OR ALTER VIEW vw_Mahasiswa_KRS
AS
SELECT
	m.NamaMahasiswa,
	k.Semester
	FROM Mahasiswa m
	JOIN KRS k ON m.MahasiswaID = k.MahasiswaID;

SELECT * FROM vw_Mahasiswa_KRS;

--STORED PROCEDURE
-- MENAMPILKAN SEMUA MAHASISWA
CREATE OR ALTER PROCEDURE sp_LihatMahasiswa
AS
BEGIN
	SELECT * FROM Mahasiswa;
END;
-- MEMANGGIL PROCEDURE
EXEC sp_LihatMahasiswa;

--SP Menambah Mahasiswa Baru
CREATE OR ALTER PROCEDURE sp_TambahMahasiswa
--VARIABEL YANG DI BUTUHKAN
@Nama VARCHAR(100),
@Prodi VARCHAR(50),
@Angkatan INT
AS
BEGIN
	INSERT INTO Mahasiswa (NamaMahasiswa, Prodi, Angkatan)
	VALUES (@Nama, @Prodi, @Angkatan);
END;

--Pemanggilan spnya
EXEC sp_TambahMahasiswa
'Nobita', 'Informatika', 2005;
EXEC sp_TambahMahasiswa
@Nama = 'Suneo',
@Angkatan = 2023,
@Prodi = 'Teknik Industri';

SELECT * FROM Mahasiswa;

--cek apakah sudah tambah belum

--TRIGGER
--TRIGGER CEGAH NILAI KOSONG
CREATE OR ALTER TRIGGER trg_CekNilai
ON Nilai
AFTER INSERT
AS
BEGIN
	IF EXISTS (
		SELECT * FROM inserted
		WHERE NilaiAkhir IS NULL
	)
	BEGIN
	--Pesan: tidak boleh kosong
	--level error : 16 (error karena input user)
	--STATE: 1 (Penanda error message)
	RAISERROR('Nilai tidak boleh kosong', 16, 1)
	ROLLBACK;
	END
END;


--tes trigger
INSERT INTO Nilai(MahasiswaID,NilaiAkhir)
VALUES (5, NULL);

INSERT INTO Nilai(MahasiswaID,NilaiAkhir)
VALUES (5, 90);

--UDF 
-- FUNGSI KONVERSI NILAI 
CREATE OR ALTER FUNCTION fn_IndeksNilai(@Nilai INT)
RETURNS CHAR(1)
AS
BEGIN
	RETURN
	CASE
		WHEN @Nilai >= 85 THEN 'A'
		WHEN @Nilai >= 70 THEN 'B'
		WHEN @Nilai >= 55 THEN 'C'
		WHEN @Nilai >= 40 THEN 'D'
		ELSE 'E'
	END
END;

SELECT dbo.fn_IndeksNilai(30);

--Fungsi cek lulus atau tidak
CREATE OR ALTER  FUNCTION fn_StatusLulus(@Nilai CHAR(2))
RETURNS VARCHAR(20)
AS
BEGIN
	RETURN
	CASE
		WHEN @Nilai IN ('A', 'b', 'C')THEN 'Lulus'
		ELSE 'Tidak lulus'
		END
	END;

SELECT dbo.fn_StatusLulus('D');