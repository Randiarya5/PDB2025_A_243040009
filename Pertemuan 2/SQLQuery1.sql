-- menampilkan semua data pada tabel product
SELECT *
FROM Production.Product;

-- menampilkan list harga productnumber, dan List price
SELECT Name, ProductNumber, ListPrice
FROM Production.Product;

-- Menampilkan data menggunakan alias kolom
SELECT Name AS [Nama barang], ListPrice AS 'Harga Jual'
From Production.Product;

--menampilkan harga baru ListPrice 1.1
SELECT Name, ListPrice, (ListPrice * 1.1) AS Hargabaru 
FROM Production.Product;

-- Menmpilkan data dengan menggabungkan string
SELECT Name + '('+ ProductNumber +')' AS ProdukLengkap
From Production.Product;

-- Filterisasi Data
-- Menampilkan product yang berwarna Red
SELECT Name, Color, ListPrice
From Production.Product
WHERE Color ='blue';

-- Menampilkan data yang listpricenya lebih dari 1000
SELECT Name, ListPrice
From Production.Product
WHERE ListPrice >1000;

-- menampilkan produk yang berwarna black dan harganya di atas 500
SELECT Name, Color, ListPrice
From Production.Product
WHERE Color= 'black' AND ListPrice >500;

-- Menampilkan produk yang berwarna red, blue, dan black
SELECT Name, Color
FROM Production.Product
WHERE Color IN ('red', 'blue', 'black')
ORDER BY Color DESC;

-- Menampilkan data yang mengandung kata 'Road'
SELECT Name, ProductNumber
FROM Production.Product
WHERE Name LIKE '%Road%';

-- Agregasi dan Pengelompokan
-- Menghitungg total baris
SELECT COUNT(*) AS TotalProduct
FROM Production.Product;

-- Menampilkan warna dan jumlahnya
SELECT Color, COUNT(*) AS JumlahProduk
FROM Production.Product
GROUP BY Color;

-- Menghitung jumlah orderqty dan rata2 unit price dari tabel sales
SELECT ProductID, SUM(OrderQty) AS TotalTerjual, AVG(UnitPrice) AS
RataRataHarga
FROM Sales.SalesOrderDetail
GROUP BY ProductID;

SELECT *
FROM Sales.SalesOrderDetail;

-- Grouping lebih dari satu kelompok
SELECT Color, Size, COUNT(*) AS Jumlah
FROM Production.Product
GROUP BY Color, Size;


-- QUERY ERROR
SELECT Color, Name, COUNT(*)
FROM Production.Product
GROUP BY Color;

-- Filter Agregasi memakai Having
-- Menampilkan warna dan jumlah nya tetapi jumlah lebih dari 20
SELECT Color, COUNT(*) AS Jumlah
FROM Production.Product
GROUP BY Color
HAVING COUNT(*) > 2;

-- menampilkan warna yang listpricenya lebih dari 500 dan jumlah warna nya lebih dari 10
SELECT Color, COUNT(*) AS Jumlah
FROM Production.Product
WHERE ListPrice > 500 
GROUP BY Color 
HAVING COUNT(*) > 1; 

-- Menampilkan data yang jumlah penjualannya lebih dari 1000
SELECT ProductID, SUM(OrderQty) AS TotalQty
FROM Sales.SalesOrderDetail
GROUP BY ProductID
HAVING SUM(OrderQty) > 10;

--Menampilkan data yang rata2 qty nya kurang dari 2
SELECT SpecialOfferID, AVG(OrderQty) AS RataRataBeli
FROM Sales.SalesOrderDetail
GROUP BY SpecialOfferID
HAVING AVG(OrderQty) > 2;

-- menampilkan produk yang harga nya lebih dari 3000 memakai MAX
SELECT Color
FROM Production.Product
GROUP BY Color
HAVING MAX(ListPrice) > 3000;

SELECT Color, ListPrice
FROM Production.Product;

-- Advanced Select dan order by
-- Menampilkan jobtitle dari tabel employee tapi tidak boleh ada duplikat
SELECT DISTINCT JobTitle
FROM HumanResources.Employee;

SELECT JobTitle
FROM HumanResources.Employee;

-- Menampilkan produk dari yang termahal ketermurah
SELECT Name, ListPrice
FROM Production.Product
ORDER BY ListPrice DESC;

-- Menampilkan data 5 produk termahal
SELECT TOP 5 Name, ListPrice
FROM Production.Product
ORDER BY ListPrice DESC;

-- OFFSET FETCH
SELECT Name, ListPrice
FROM Production.Product
ORDER BY ListPrice DESC
OFFSET 2 ROWS
FETCH NEXT 4 ROWS ONLY;

SELECT *
FROM Production.Product;

-- Menampilkan data 3 TOP
SELECT TOP 3 Color, SUM(ListPrice) AS TotalNilaiStok
FROM Production.Product
WHERE ListPrice > 0 
GROUP BY Color 
ORDER BY TotalNilaiStok DESC;