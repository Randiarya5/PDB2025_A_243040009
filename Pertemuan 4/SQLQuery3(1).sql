USE KampusDB;

-- CROSS JOIN
-- MENAMPILKAN SEMUA KOMBINASI MAHASISWA DAN MATAKULIAH
SELECT NamaMahasiswa FROM Mahasiswa
SELECT NamaMK FROM MataKuliah

SELECT M.NamaMahasiswa, MK.NamaMK
FROM Mahasiswa AS M
CROSS JOIN MataKuliah AS MK;

SELECT NamaDosen FROM Dosen
SELECT KodeRuangan FROM Ruangan;

SELECT D.NamaDosen, R.KodeRuangan
FROM Dosen D
CROSS JOIN Ruangan R;

--LEFT JOIN
-- Menampilkan semua mahasiswa, termasuk yang tidak mengambil krs
SELECT M.NamaMahasiswa, K.MataKuliahID
FROM Mahasiswa M
LEFT JOIN KRS K ON M.MahasiswaID = K.MahasiswaID;
-- Menampilkan semua Matakkuliah
SELECT MK.NamaMK, J.Hari
FROM MataKuliah MK
LEFT JOIN JadwalKuliah J ON MK.MataKuliahID = J.MataKuliahID;

--RIGHT JOIN
-- Menampilkan semua jadwal, walaupun tidak ada matakuliah
SELECT MK.NamaMK, J.Hari
FROM MataKuliah MK
RIGHT JOIN JadwalKuliah J ON MK.MataKuliahID = J.MataKuliahID;
-- menampilkan semua  ruangan
SELECT R.KodeRuangan, J.Hari
FROM JadwalKuliah J
RIGHT JOIN  Ruangan R ON J.RuanganID = R.RuanganID;

-- Innerjoin
--Menggabungkan tabel mahasiswa dan matakuliah
SELECT * FROM Mahasiswa
SELECT * FROM KRS
SELECT * FROM Dosen
SELECT * FROM Ruangan

SELECT M.NamaMahasiswa, MK.NamaMK
FROM KRS K
INNER JOIN Mahasiswa M ON K.MahasiswaID = M.MahasiswaID
INNER JOIN MataKuliah MK ON K.MataKuliahID = MK.MataKuliahID;

-- menampilkan matakuliah dan dosen pengampunya
SELECT MK.NamaMK, D.NamaDosen
FROM MataKuliah MK
JOIN Dosen D ON MK.DosenID = D.DosenID;

--Menampilkan Jadwal Lengkap MK + DOSEN + Ruangan
SELECT MK.NamaMK, D.NamaDosen, R.KodeRuangan, J.Hari
FROM JadwalKuliah J
INNER JOIN MataKuliah MK ON J.MataKuliahID = MK.MataKuliahID
INNER JOIN Dosen D ON J.DosenID = D.DosenID
INNER JOIN Ruangan R ON J.RuanganID = R.RuanganID;

--Menampilkan Mahasiswa dan nilainya

SELECT M.NamaMahasiswa, MK.NamaMK, N.NilaiAkhir
FROM Nilai N
INNER JOIN Mahasiswa M ON N.MahasiswaID = M.MahasiswaID
INNER JOIN MataKuliah MK ON N.MataKuliahID = MK.MataKuliahID;

-- Menampilkan dosen dan matakuliah yang diajar
SELECT D.NamaDosen, MK.NamaMK
FROM Dosen D
INNER JOIN MataKuliah MK ON D.DosenID = MK.DosenID

--SELF JOIN

SELECT  A.NamaMahasiswa AS Mahasiswa1,
		B.NamaMahasiswa AS Mahasiswa2,
		A.Prodi
		FROM Mahasiswa A
		INNER JOIN Mahasiswa B ON A.Prodi = B.Prodi
		Where A.MahasiswaID < B.MahasiswaID;

--LATIHAN
--1.Tampilkan nama mahasiswa beserta prodi-nya dari tabel Mahasiswa,tetapi hanya mahasiswa yang memiliki nilai di tabel Nilai.
SELECT M.NamaMahasiswa, M.Prodi
FROM Mahasiswa M
INNER JOIN Nilai N ON M.MahasiswaID = N.MahasiswaID
GROUP BY M.NamaMahasiswa, M.Prodi;
--2.Tampilkan nama dosen dan ruangan tempat dosen tersebut mengajar
SELECT DISTINCT D.NamaDosen, R.KodeRuangan
FROM Dosen D
JOIN JadwalKuliah J ON D.DosenID = J.DosenID
JOIN Ruangan R ON J.RuanganID = R.RuanganID;
--3. Tampilkan daftar mahasiswa yang mengambil suatu mata kuliah beserta nama mata kuliah dan dosen pengampu-nya.
SELECT M.NamaMahasiswa, MK.NamaMK, D.NamaDosen
FROM Nilai N
INNER JOIN Mahasiswa M ON N.MahasiswaID = M.MahasiswaID
INNER JOIN MataKuliah MK ON N.MataKuliahID = MK.MataKuliahID
INNER JOIN Dosen D ON MK.DosenID = D.DosenID;
--4. Tampilkan jadwal kuliah berisi nama mata kuliah, nama dosen, dan hari kuliah, tetapi tidak perlu menampilkan ruangan.
SELECT MK.NamaMK, D.NamaDosen, J.Hari
FROM JadwalKuliah J
JOIN MataKuliah MK ON J.MataKuliahID = MK.MataKuliahID
JOIN Dosen D ON J.DosenID = D.DosenID
ORDER BY J.Hari, MK.NamaMK;
--5. Tampilkan nilai mahasiswa lengkap dengan nama mahasiswa, nama mata kuliah, nama dosen pengampu, dan nilai akhirnya.
SELECT M.NamaMahasiswa, 
       MK.NamaMK, 
       D.NamaDosen, 
       N.NilaiAkhir
FROM Nilai N
INNER JOIN Mahasiswa M ON N.MahasiswaID = M.MahasiswaID
INNER JOIN MataKuliah MK ON N.MataKuliahID = MK.MataKuliahID
INNER JOIN Dosen D ON MK.DosenID = D.DosenID;
