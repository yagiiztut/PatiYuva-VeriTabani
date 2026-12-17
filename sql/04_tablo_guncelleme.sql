-- =============================================================
-- PatiYuva - 04: Tablo ve veri güncelleme işlemleri
-- (ALTER TABLE, UPDATE, DELETE, RENAME TABLE, DROP TABLE)
-- =============================================================
USE PatiYuvaDB;

-- G1. Sahiplenici tablosuna ev tipi bilgisi ekle (ALTER TABLE ... ADD).
ALTER TABLE Sahiplenici ADD EvTipi VARCHAR(20);

-- G2. 3 ve 5 numaralı sahipleniciler bahçeli evde oturuyor (UPDATE ... WHERE ... IN).
UPDATE Sahiplenici SET EvTipi = 'Bahçeli' WHERE SahipID IN (3, 5);

-- G3. Selin Yurt'un başvurusu onaylandı: Mavi'yi sahiplendi.
UPDATE Hayvan SET SahipID = 7 WHERE HayvanID = 114;
UPDATE Hayvan SET SahiplenmeTarihi = '2026-12-05' WHERE HayvanID = 114;

-- G4. Duman'ın eksik aşıları tamamlandı.
UPDATE SaglikKarti SET AsiDurumu = 'Tam' WHERE HayvanID = 104;

-- G5. Üsküdar barınağına yeni bölüm eklendi: kapasite 20 arttı.
UPDATE Barinak SET Kapasite = Kapasite + 20 WHERE BarinakID = 2;

-- G6. Aşı ücretlerine %10 zam yapıldı (aşı muayeneleri: 5, 8, 12, 15).
--     Not: Workbench'in "safe update" ayarı, birincil anahtar olmayan bir sütuna
--     göre (Islem = 'Aşı') toplu güncellemeye izin vermez; bu yüzden kayıtlar
--     birincil anahtarla (MuayeneID) seçilmiştir.
UPDATE Muayene SET Ucret = Ucret * 1.10 WHERE MuayeneID IN (5, 8, 12, 15);

-- G7. Yanlışlıkla girilen 18 numaralı muayene kaydını sil (DELETE FROM ... WHERE).
DELETE FROM Muayene WHERE MuayeneID = 18;

-- G8. Ev tipi bilgisine gerek kalmadı: sütunu kaldır (ALTER TABLE ... DROP COLUMN).
ALTER TABLE Sahiplenici DROP COLUMN EvTipi;

-- G9. Muayene tablosunun adını değiştir ve geri al (RENAME TABLE).
RENAME TABLE Muayene TO VeterinerZiyareti;
RENAME TABLE VeterinerZiyareti TO Muayene;

-- G10. Geçici bir bağış listesi tablosu oluştur, sonra tamamen sil (DROP TABLE).
CREATE TABLE GeciciBagis (BagisID INT PRIMARY KEY, Aciklama VARCHAR(100));
DROP TABLE GeciciBagis;

-- Kontrol: güncellenen hayvan kaydı
SELECT HayvanID, Ad, SahipID, SahiplenmeTarihi FROM Hayvan WHERE HayvanID = 114;
