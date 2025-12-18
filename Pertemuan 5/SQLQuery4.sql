USE KampusDB;
-- SUBQUERY
-- MENAMBAHKAN DOSEN YANG MENGAJAR DI MATAKULIAH BASIS DATA
SELECT NamaDosen
FROM Dosen
WHERE DosenID = (
	SELECT DosenID
	FROM MataKuliah
	WHERE NamaMK = 'basis data'
);

--MENAMPILKAN MAHASISWA YANG MEMILIKI NILAI A
SELECT NamaMahasiswa
FROM Mahasiswa
WHERE MahasiswaID IN (
	SELECT MahasiswaID
	FROM Nilai
	WHERE NilaiAkhir = 'A'
);

-- Menampilkan Daftar Prodi yang mahasiswa nya lebih dari 2
SELECT Prodi, TotalMhs
FROM(
	SELECT Prodi, COUNT(*) AS TotalMhs
	FROM Mahasiswa
	GROUP BY Prodi
)AS HitungMhs
WHERE TotalMhs > 2;

--Menampilkan mata kuliah yang di ajarkan oleh dosen dari prodi informatika
SELECT NamaMK
FROM MataKuliah
WHERE DosenID IN (
SELECT DosenID
FROM Dosen
WHERE Prodi = 'Informatika' 
);

WITH MhsIF AS (
	SELECT *
	FROM Mahasiswa
	WHERE Prodi = 'Informatika'
)
SELECT NamaMahasiswa, Angkatan
FROM MhsIF;

--CTE Untuk menghitung jumlah mahasiswa per prodi
WITH JumlahPerProdi AS (
	SELECT Prodi, COUNT(*) AS TotalMahasiswa
	FROM Mahasiswa
	GROUP BY Prodi
)
SELECT *
FROM JumlahPerProdi;

--SET OPERATOR 
--UNION: MENGGABUNGKAN DAFTAR NAMA DOSEN DAN NAMA MAHASISWA
SELECT NamaDosen AS Nama
FROM Dosen
UNION
SELECT NamaMahasiswa
FROM Mahasiswa;

--UNION ALL : MENGGABUNGKAN RUANGAN YANG KAPASITAS NYA LEBIH DARI 40 DAN KURANG 40
SELECT KodeRuangan, Kapasitas
FROM Ruangan
WHERE Kapasitas > 40
UNION ALL
SELECT KodeRuangan, Kapasitas
FROM Ruangan
WHERE Kapasitas < 40;

--INTERSECT: MAHASISWA YANG ADA DI TABEL KRS DAN DI TABEL NILAI
SELECT MahasiswaID
FROM KRS
INTERSECT
SELECT MahasiswaID
FROM Nilai

--EXCEPT: MAHASISWA YANG TERDAPAT DI TABEL KRS TAPI BELUM DAPET NILAI
SELECT MahasiswaID
FROM KRS
EXCEPT
SELECT MahasiswaID
FROM Nilai

--ROLLUP : ROLLUP jumlah mahasiswa per prodi dan total keseluruhan
SELECT Prodi, COUNT(*) AS TotalMahasiswa
FROM Mahasiswa
GROUP BY ROLLUP(Prodi);

--CUBE: jumlah mahasiswa berdasarkan prodi dan angkatan
SELECT Prodi, Angkatan, COUNT(*) AS TotalMahasiswa
FROM Mahasiswa
GROUP BY CUBE (Prodi, Angkatan)

--GROUPING SETS
--TOTAL MAHASISWA BERDASARKAN PRODI, ANGKATAN KESELURUHAN
SELECT Prodi, Angkatan, COUNT(*) AS TotalMahasiswa
FROM Mahasiswa
GROUP BY GROUPING SETS(
(Prodi), --subtotal per prodi
(Angkatan), --subtotal per angkatan
() -- grand total/total mahasiswanya
);

--WINDOW FUNCTION
-- Menampilkan mahasiswa 
SELECT NamaMahasiswa, Prodi, COUNT(*)
FROM Mahasiswa
GROUP BY NamaMahasiswa, Prodi;

SELECT NamaMahasiswa, Prodi, COUNT(*) OVER (PARTITION BY Prodi) AS TotalMahasiswaPerProdi
FROM Mahasiswa;