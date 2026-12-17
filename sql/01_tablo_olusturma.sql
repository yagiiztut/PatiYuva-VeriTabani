-- =============================================================
-- PatiYuva - Hayvan Barınağı ve Sahiplendirme Takip Veri Tabanı
-- 01: Veri tabanı ve tabloların oluşturulması (DDL)
-- Ders: Veri Tabanı Yönetim Sistemleri
-- =============================================================

-- Veri tabanını oluştur ve seç.
-- Dosya tekrar çalıştırılabilsin diye önce eski veri tabanı (varsa) silinir.
DROP DATABASE IF EXISTS PatiYuvaDB;
CREATE DATABASE PatiYuvaDB;
USE PatiYuvaDB;

-- Barinak: hayvanların kaldığı barınaklar (başka tabloya bağlı değil, ilk o oluşturulur)
CREATE TABLE Barinak (
    BarinakID INT PRIMARY KEY,
    BarinakAdi VARCHAR(50),
    Ilce VARCHAR(30),
    Kapasite SMALLINT,
    Telefon CHAR(10)
);

-- Sahiplenici: hayvan sahiplenmek için başvuran kişiler
CREATE TABLE Sahiplenici (
    SahipID INT PRIMARY KEY,
    Ad VARCHAR(50),
    Soyad VARCHAR(50),
    Telefon CHAR(10),
    Eposta VARCHAR(100),
    Sehir VARCHAR(30),
    BasvuruTarihi DATE
);

-- Veteriner: barınaklara hizmet veren veteriner hekimler
CREATE TABLE Veteriner (
    VeterinerID INT PRIMARY KEY,
    Ad VARCHAR(50),
    Soyad VARCHAR(50),
    Uzmanlik VARCHAR(30),
    Telefon CHAR(10)
);

-- Hayvan: barınaktaki her hayvan
--   Barinak 1 - n Hayvan     (her hayvan bir barınakta kalır)
--   Sahiplenici 1 - n Hayvan (bir kişi birden çok hayvan sahiplenebilir;
--                             henüz sahiplenilmemiş hayvanda SahipID boş/NULL kalır)
CREATE TABLE Hayvan (
    HayvanID INT PRIMARY KEY,
    BarinakID INT,
    SahipID INT,
    Ad VARCHAR(30),
    Tur VARCHAR(10),
    Cins VARCHAR(30),
    Cinsiyet CHAR(1),
    YasAy SMALLINT,
    KabulTarihi DATE,
    SahiplenmeTarihi DATE,
    FOREIGN KEY (BarinakID) REFERENCES Barinak(BarinakID),
    FOREIGN KEY (SahipID) REFERENCES Sahiplenici(SahipID)
);

-- SaglikKarti: Hayvan 1 - 1 SaglikKarti
--   HayvanID hem birincil hem yabancı anahtardır;
--   böylece bir hayvanın yalnızca bir sağlık kartı olabilir.
CREATE TABLE SaglikKarti (
    HayvanID INT PRIMARY KEY,
    CipNo VARCHAR(15),
    Kilo DECIMAL(4,1),
    Kisir BOOL,
    AsiDurumu VARCHAR(10),
    SonKontrol DATE,
    FOREIGN KEY (HayvanID) REFERENCES Hayvan(HayvanID)
);

-- Muayene: Hayvan n - m Veteriner ilişkisinin tablosu
--   Bir hayvanı birçok veteriner, bir veteriner de birçok hayvanı muayene eder.
--   İlişkinin kendi bilgileri (zaman, yapılan işlem, ücret) bu tabloda tutulur.
CREATE TABLE Muayene (
    MuayeneID INT PRIMARY KEY,
    HayvanID INT,
    VeterinerID INT,
    MuayeneZamani DATETIME,
    Islem VARCHAR(40),
    Ucret DECIMAL(7,2),
    FOREIGN KEY (HayvanID) REFERENCES Hayvan(HayvanID),
    FOREIGN KEY (VeterinerID) REFERENCES Veteriner(VeterinerID)
);
