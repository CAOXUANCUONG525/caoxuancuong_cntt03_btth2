create database qltruonghoc;
use qltruonghoc;

DROP TABLE IF EXISTS DangKy;
DROP TABLE IF EXISTS Diem;
DROP TABLE IF EXISTS MonHoc;
DROP TABLE IF EXISTS SinhVien;
DROP TABLE IF EXISTS KhoaHoc;
DROP TABLE IF EXISTS GiangVien;

CREATE TABLE GiangVien (
    MaGiangVien INT PRIMARY KEY,
    TenGiangVien NVARCHAR(100)
);

CREATE TABLE KhoaHoc (
    MaKhoaHoc INT PRIMARY KEY,
    TenKhoaHoc NVARCHAR(100),
    MaGiangVien INT,
    FOREIGN KEY (MaGiangVien) REFERENCES GiangVien(MaGiangVien)
);

CREATE TABLE SinhVien (
    MaSV INT PRIMARY KEY,
    TenSV NVARCHAR(100),
    NgaySinh DATE
);

CREATE TABLE MonHoc (
    MaMonHoc INT PRIMARY KEY,
    TenMonHoc NVARCHAR(100)
);

CREATE TABLE Diem (
    MaSV INT,
    MaMonHoc INT,
    DiemThi FLOAT,
    PRIMARY KEY (MaSV, MaMonHoc),
    FOREIGN KEY (MaSV) REFERENCES SinhVien(MaSV),
    FOREIGN KEY (MaMonHoc) REFERENCES MonHoc(MaMonHoc)
);

CREATE TABLE DangKy (
    MaSV INT,
    MaKhoaHoc INT,
    PRIMARY KEY (MaSV, MaKhoaHoc),
    FOREIGN KEY (MaSV) REFERENCES SinhVien(MaSV),
    FOREIGN KEY (MaKhoaHoc) REFERENCES KhoaHoc(MaKhoaHoc)
);


INSERT INTO GiangVien VALUES 
(1, 'Nguyen Xuan Thuc'), 
(2, 'Ngo Van Quy'), 
(3, 'Trinh Quoc Hai');

INSERT INTO KhoaHoc VALUES 
(101, 'Fullstack Web', 1), 
(102, 'Data Science', 2), 
(103, 'UI/UX Design', NULL); 

INSERT INTO SinhVien VALUES 
(201, 'Hoang Long', '2005-05-15'),
(202, 'Minh Thu', '2005-11-20'),
(203, 'Anh Tuan', '2004-03-10');

INSERT INTO MonHoc VALUES 
(1, 'Lập trình Web'), 
(2, 'Co so du lieu');

INSERT INTO Diem VALUES 
(201, 1, 8.5), 
(202, 1, 9.5), 
(203, 1, 7.0);

INSERT INTO DangKy VALUES 
(201, 101), 
(202, 101), 
(203, 102);



SELECT KhoaHoc.TenKhoaHoc, GiangVien.TenGiangVien
FROM KhoaHoc
LEFT JOIN GiangVien ON KhoaHoc.MaGiangVien = GiangVien.MaGiangVien;


SELECT * FROM SinhVien WHERE YEAR(NgaySinh) = 2005;
SELECT SinhVien.TenSV, SinhVien.MaSV, Diem.DiemThi
FROM SinhVien
JOIN Diem ON SinhVien.MaSV = Diem.MaSV
JOIN MonHoc ON Diem.MaMonHoc = MonHoc.MaMonHoc
WHERE MonHoc.TenMonHoc = 'Lập trình Web'
ORDER BY Diem.DiemThi DESC;

SELECT SinhVien.TenSV, KhoaHoc.TenKhoaHoc, GiangVien.TenGiangVien
FROM SinhVien
JOIN DangKy ON SinhVien.MaSV = DangKy.MaSV
JOIN KhoaHoc ON DangKy.MaKhoaHoc = KhoaHoc.MaKhoaHoc
JOIN GiangVien ON KhoaHoc.MaGiangVien = GiangVien.MaGiangVien;
