USE KursusCodingDB;
GO

-- ==============================================================
-- TAHAP 0: BERSIHKAN DATA LAMA & RESET ID (OPSIONAL TAPI DISARANKAN)
-- Urutan Delete: Anak -> Induk (Child -> Parent)
-- ==============================================================
DELETE FROM TrPendaftaran;
DELETE FROM TrKelas;
DELETE FROM MsKursus;
DELETE FROM MsInstruktur;
DELETE FROM MsPeserta;

-- Reset Counter ID kembali ke 0
DBCC CHECKIDENT ('TrPendaftaran', RESEED, 0);
DBCC CHECKIDENT ('TrKelas', RESEED, 0);
DBCC CHECKIDENT ('MsKursus', RESEED, 0);
DBCC CHECKIDENT ('MsInstruktur', RESEED, 0);
DBCC CHECKIDENT ('MsPeserta', RESEED, 0);
GO

-- ==========================================
-- 1. INSERT MS PESERTA (30 Data)
-- ==========================================
INSERT INTO MsPeserta (NamaLengkap, AlamatEmail, NomorTelepon, AlamatDomisili, TanggalBergabung) VALUES 
('Aditya Pratama', 'aditya.p@gmail.com', '081211110001', 'Jakarta Selatan', '2024-01-01'),
('Bunga Citra', 'bunga.citra@yahoo.com', '081211110002', 'Jakarta Barat', '2024-01-02'),
('Chandra Wijaya', 'chandra.w@outlook.com', '081211110003', 'Bandung', '2024-01-03'),
('Dewi Sandra', 'dewi.sandra@gmail.com', '081211110004', 'Surabaya', '2024-01-04'),
('Eko Patrio', 'eko.patrio@media.id', '081211110005', 'Semarang', '2024-01-05'),
('Fanny Ghassani', 'fanny.g@gmail.com', '081211110006', 'Yogyakarta', '2024-01-06'),
('Gilang Dirga', 'gilang.dirga@tv.com', '081211110007', 'Jakarta Timur', '2024-01-07'),
('Hesti Purwadinata', 'hesti.p@tonight.com', '081211110008', 'Bogor', '2024-01-08'),
('Indra Bekti', 'indra.bekti@host.com', '081211110009', 'Depok', '2024-01-09'),
('Julie Estelle', 'julie.estelle@movie.id', '081211110010', 'Tangerang', '2024-01-10'),
('Kevin Julio', 'kevin.julio@actor.com', '081211110011', 'Bekasi', '2024-01-11'),
('Luna Maya', 'luna.maya@model.com', '081211110012', 'Denpasar', '2024-01-12'),
('Marcel Chandrawinata', 'marcel.c@gmail.com', '081211110013', 'Medan', '2024-01-13'),
('Nadine Chandrawinata', 'nadine.c@earth.com', '081211110014', 'Raja Ampat', '2024-01-14'),
('Omesh Ananda', 'omesh.motor@gmail.com', '081211110015', 'Bandung', '2024-01-15'),
('Prilly Latuconsina', 'prilly.l@edu.id', '081211110016', 'Tangerang Selatan', '2024-01-16'),
('Qibil Changcuters', 'qibil.c@band.com', '081211110017', 'Bandung', '2024-01-17'),
('Raffi Ahmad', 'raffi.ahmad@rans.id', '081211110018', 'Jakarta Selatan', '2024-01-18'),
('Sule Sutisna', 'sule.prikitiw@comedy.com', '081211110019', 'Cimahi', '2024-01-19'),
('Tora Sudiro', 'tora.sudiro@motor.com', '081211110020', 'Jakarta Selatan', '2024-01-20'),
('Uus Standup', 'uus.biasa@komika.com', '081211110021', 'Jakarta Selatan', '2024-01-21'),
('Vincent Rompies', 'vincent.r@vindes.id', '081211110022', 'Jakarta Pusat', '2024-01-22'),
('Wendy Cagur', 'wendy.cagur@lapor.com', '081211110023', 'Depok', '2024-01-23'),
('Xena Xaviera', 'xena.x@gamer.com', '081211110024', 'Malang', '2024-01-24'),
('Yuki Kato', 'yuki.kato@japan.id', '081211110025', 'Jakarta Timur', '2024-01-25'),
('Zaskia Adya Mecca', 'zaskia.mecca@hijab.com', '081211110026', 'Yogyakarta', '2024-01-26'),
('Andre Taulany', 'andre.t@komandan.com', '081211110027', 'Tangerang Selatan', '2024-01-27'),
('Desta Mahendra', 'desta.80s@vindes.id', '081211110028', 'Jakarta Selatan', '2024-01-28'),
('Enzy Storia', 'enzy.storia@tonight.com', '081211110029', 'Cilandak', '2024-01-29'),
('Surya Insomnia', 'surya.insomnia@podkes.com', '081211110030', 'Bekasi', '2024-01-30');
GO

-- ==========================================
-- 2. INSERT MS INSTRUKTUR (30 Data)
-- ==========================================
INSERT INTO MsInstruktur (NamaInstruktur, KeahlianUtama, AlamatEmail) VALUES
('Sandhika Galih', 'Web Development', 'sandhika@wpu.com'),
('Eko Kurniawan', 'Java & Golang', 'eko@pzn.com'),
('Dea Afrizal', 'Basic Programming', 'dea@frizal.com'),
('Pukis Programmer', 'Cyber Security', 'pukis@sec.com'),
('Pak Dhika', 'Frontend React', 'dhika@react.com'),
('Bu Siska', 'UI/UX Design', 'siska@design.com'),
('Coach Justin', 'Data Analyst', 'justin@data.com'),
('Dr. Tirta', 'Health Tech', 'tirta@medtech.com'),
('Raditya Dika', 'Content Strategy', 'radit@story.com'),
('Deddy Corbuzier', 'Leadership', 'deddy@smart.com'),
('Ria Ricis', 'Social Media', 'ria@yt.com'),
('Atta Halilintar', 'Digital Marketing', 'atta@biz.com'),
('Jerome Polin', 'Mathematics & Logic', 'jerome@nihongo.com'),
('Maudy Ayunda', 'Education Tech', 'maudy@edu.com'),
('Cinta Laura', 'Public Speaking', 'cinta@speak.com'),
('Najwa Shihab', 'Journalism Data', 'nana@narasi.com'),
('Rocky Gerung', 'Critical Thinking', 'rocky@logic.com'),
('Hotman Paris', 'Law & Tech', 'hotman@law.com'),
('Gita Wirjawan', 'Business Tech', 'gita@game.com'),
('Helmy Yahya', 'Broadcasting', 'helmy@tv.com'),
('Chef Renatta', 'Culinary Tech', 'renatta@food.com'),
('Chef Juna', 'Kitchen Management', 'juna@chef.com'),
('Chef Arnold', 'Food Business', 'arnold@biz.com'),
('Boy William', 'English for Dev', 'boy@english.com'),
('Daniel Mananta', 'Podcast Tech', 'daniel@pod.com'),
('Denny Sumargo', 'Video Editing', 'denny@basket.com'),
('Arief Muhammad', 'Entrepreneurship', 'arief@nasipadang.com'),
('Reza Arap', 'Game Development', 'reza@weird.com'),
('Windah Basudara', 'Streaming Tech', 'windah@bocil.com'),
('Jess No Limit', 'Mobile Gaming Dev', 'jess@mlbb.com');
GO

-- ==========================================
-- 3. INSERT MS KURSUS (30 Data)
-- ==========================================
INSERT INTO MsKursus (NamaMateri, DeskripsiSingkat, HargaKursus, TotalDurasiJam) VALUES
('HTML & CSS Dasar', 'Belajar membuat website statis', 500000, 10),
('Javascript Dasar', 'Logika pemrograman JS', 600000, 15),
('Javascript Lanjutan', 'DOM dan Async Await', 750000, 20),
('React JS Frontend', 'Membangun SPA dengan React', 1500000, 30),
('Vue JS Framework', 'Frontend modern dengan Vue', 1400000, 25),
('Angular Framework', 'Enterprise Frontend', 1600000, 35),
('Node JS Backend', 'Rest API dengan Express', 1500000, 25),
('Golang Backend', 'High performance backend', 2000000, 30),
('Java Spring Boot', 'Enterprise Backend Java', 2500000, 40),
('Python Dasar', 'Pengenalan syntax Python', 500000, 10),
('Data Science Python', 'Pandas, NumPy, Matplotlib', 3000000, 40),
('Machine Learning', 'Scikit-Learn dan TensorFlow', 4000000, 50),
('SQL Database', 'Query dasar hingga advanced', 800000, 15),
('NoSQL MongoDB', 'Database non-relasional', 900000, 15),
('Git & GitHub', 'Version Control System', 300000, 5),
('Docker & Kubernetes', 'Containerization & DevOps', 2500000, 30),
('Cyber Security Basic', 'Ethical Hacking intro', 3500000, 30),
('Flutter Mobile', 'Android & iOS development', 2200000, 35),
('Kotlin Android', 'Native Android Dev', 2300000, 35),
('Swift iOS', 'Native iOS Development', 3000000, 35),
('UI/UX Design', 'Figma dan prototyping', 1200000, 20),
('Digital Marketing', 'SEO dan SEM dasar', 1000000, 15),
('Excel Advanced', 'VLOOKUP dan Macro', 400000, 10),
('Power BI', 'Visualisasi data bisnis', 1500000, 20),
('C++ Game Dev', 'Dasar pemrograman game', 2000000, 30),
('Unity 3D', 'Membuat game 3D', 2500000, 35),
('Blockchain Basic', 'Intro to Crypto & Web3', 3000000, 20),
('Cloud AWS', 'Amazon Web Services intro', 2800000, 25),
('Cloud GCP', 'Google Cloud Platform', 2800000, 25),
('Softskill IT', 'Komunikasi dan teamwork', 200000, 5);
GO

-- ==========================================
-- 4. INSERT TR KELAS (30 Data)
-- Menghubungkan Kursus (ID 1-30) dengan Instruktur (ID 1-30)
-- ==========================================
INSERT INTO TrKelas (NamaBatchKelas, KursusId, InstrukturId, TanggalMulai, TanggalSelesai, KuotaMaksimal) VALUES
('Batch Web-01', 1, 1, '2024-02-01', '2024-02-10', 20),
('Batch JS-01', 2, 1, '2024-02-05', '2024-02-20', 20),
('Batch JS-Adv-01', 3, 2, '2024-03-01', '2024-03-20', 15),
('Batch React-01', 4, 3, '2024-03-05', '2024-04-05', 15),
('Batch Vue-01', 5, 4, '2024-03-10', '2024-04-05', 20),
('Batch Ang-01', 6, 5, '2024-04-01', '2024-05-01', 20),
('Batch Node-01', 7, 2, '2024-04-05', '2024-05-01', 15),
('Batch Go-01', 8, 2, '2024-05-01', '2024-06-01', 15),
('Batch Java-01', 9, 2, '2024-05-10', '2024-06-20', 20),
('Batch Py-01', 10, 3, '2024-02-01', '2024-02-10', 25),
('Batch DS-01', 11, 7, '2024-03-01', '2024-04-10', 20),
('Batch ML-01', 12, 13, '2024-04-15', '2024-06-01', 15),
('Batch SQL-01', 13, 16, '2024-02-15', '2024-03-01', 30),
('Batch NoSQL-01', 14, 28, '2024-03-05', '2024-03-20', 20),
('Batch Git-01', 15, 1, '2024-02-01', '2024-02-05', 50),
('Batch Docker-01', 16, 2, '2024-06-01', '2024-07-01', 20),
('Batch Sec-01', 17, 4, '2024-05-01', '2024-06-01', 15),
('Batch Flutter-01', 18, 5, '2024-03-01', '2024-04-05', 20),
('Batch Kotlin-01', 19, 29, '2024-04-01', '2024-05-05', 20),
('Batch Swift-01', 20, 30, '2024-05-01', '2024-06-05', 15),
('Batch UIUX-01', 21, 6, '2024-03-01', '2024-03-20', 25),
('Batch Mkt-01', 22, 12, '2024-02-10', '2024-02-25', 30),
('Batch Excel-01', 23, 7, '2024-02-01', '2024-02-10', 40),
('Batch PBI-01', 24, 7, '2024-03-01', '2024-03-20', 25),
('Batch CPP-01', 25, 28, '2024-04-01', '2024-05-01', 20),
('Batch Unity-01', 26, 28, '2024-05-05', '2024-06-10', 20),
('Batch Crypto-01', 27, 27, '2024-06-01', '2024-06-20', 30),
('Batch AWS-01', 28, 2, '2024-05-01', '2024-05-25', 20),
('Batch GCP-01', 29, 2, '2024-06-01', '2024-06-25', 20),
('Batch Soft-01', 30, 10, '2024-02-01', '2024-02-05', 50);
GO

-- ==========================================
-- 5. INSERT TR PENDAFTARAN (30 Data)
-- Menghubungkan Peserta (ID 1-30) dengan Kelas (ID 1-30)
-- ==========================================
INSERT INTO TrPendaftaran (NomorRegistrasi, PesertaId, KelasId, TanggalTransaksi, StatusPembayaran) VALUES
('REG-2024-001', 1, 1, '2024-01-28', 'Lunas'),
('REG-2024-002', 2, 2, '2024-01-29', 'Lunas'),
('REG-2024-003', 3, 3, '2024-02-25', 'Cicilan'),
('REG-2024-004', 4, 4, '2024-03-01', 'Lunas'),
('REG-2024-005', 5, 5, '2024-03-02', 'Belum Lunas'),
('REG-2024-006', 6, 6, '2024-03-25', 'Lunas'),
('REG-2024-007', 7, 7, '2024-04-01', 'Lunas'),
('REG-2024-008', 8, 8, '2024-04-28', 'Cicilan'),
('REG-2024-009', 9, 9, '2024-05-05', 'Lunas'),
('REG-2024-010', 10, 10, '2024-01-25', 'Lunas'),
('REG-2024-011', 11, 11, '2024-02-25', 'Belum Lunas'),
('REG-2024-012', 12, 12, '2024-04-10', 'Lunas'),
('REG-2024-013', 13, 13, '2024-02-10', 'Lunas'),
('REG-2024-014', 14, 14, '2024-03-01', 'Lunas'),
('REG-2024-015', 15, 15, '2024-01-30', 'Lunas'),
('REG-2024-016', 16, 16, '2024-05-25', 'Cicilan'),
('REG-2024-017', 17, 17, '2024-04-28', 'Lunas'),
('REG-2024-018', 18, 18, '2024-02-28', 'Lunas'),
('REG-2024-019', 19, 19, '2024-03-28', 'Belum Lunas'),
('REG-2024-020', 20, 20, '2024-04-28', 'Lunas'),
('REG-2024-021', 21, 21, '2024-02-25', 'Lunas'),
('REG-2024-022', 22, 22, '2024-02-05', 'Lunas'),
('REG-2024-023', 23, 23, '2024-01-31', 'Lunas'),
('REG-2024-024', 24, 24, '2024-02-28', 'Cicilan'),
('REG-2024-025', 25, 25, '2024-03-25', 'Lunas'),
('REG-2024-026', 26, 26, '2024-05-01', 'Lunas'),
('REG-2024-027', 27, 27, '2024-05-25', 'Lunas'),
('REG-2024-028', 28, 28, '2024-04-25', 'Lunas'),
('REG-2024-029', 29, 29, '2024-05-25', 'Belum Lunas'),
('REG-2024-030', 30, 30, '2024-01-30', 'Lunas');
GO

-- ==========================================
-- CEK HASIL
-- ==========================================
SELECT * FROM MsPeserta;
SELECT * FROM MsInstruktur;
SELECT * FROM MsKursus;
SELECT * FROM TrKelas;
SELECT * FROM TrPendaftaran;