-- =============================================================
-- PatiYuva - 05: Kısıt testleri (bilerek hatalı veri girişi)
-- Bu komutların HATA VERMESİ beklenir. Veri tabanı, tanımlanan
-- PRIMARY KEY ve FOREIGN KEY kısıtları sayesinde hatalı veriyi reddeder.
-- MySQL Workbench'te her satırı ayrı ayrı (Ctrl + Enter) çalıştırın.
-- =============================================================
USE PatiYuvaDB;

-- T1. Var olan veri tabanını tekrar oluşturmak.
--     Beklenen: Error Code: 1007. Can't create database 'patiyuvadb'; database exists
CREATE DATABASE PatiYuvaDB;

-- T2. Aynı numarayla (101) ikinci bir hayvan eklemek.
--     Beklenen: Error Code: 1062. Duplicate entry '101' for key 'hayvan.PRIMARY'
INSERT INTO Hayvan VALUES (101, 1, NULL, 'Tekrar', 'Kedi', 'Tekir', 'E', 5, '2026-12-01', NULL);

-- T3. Var olmayan bir barınağa (9) hayvan kaydetmek.
--     Beklenen: Error Code: 1452. Cannot add or update a child row: a foreign key constraint fails
INSERT INTO Hayvan VALUES (150, 9, NULL, 'Hayalet', 'Köpek', 'Kangal', 'E', 10, '2026-12-01', NULL);

-- T4. Bir hayvana ikinci sağlık kartı açmak (bire-bir ilişki bozulamaz).
--     Beklenen: Error Code: 1062. Duplicate entry '101' for key 'saglikkarti.PRIMARY'
INSERT INTO SaglikKarti VALUES (101, '900108000099999', 4.0, 1, 'Tam', '2026-12-01');

-- T5. Kayıtlı olmayan bir veterinere (99) muayene yazmak.
--     Beklenen: Error Code: 1452 (yabancı anahtar hatası)
INSERT INTO Muayene VALUES (99, 102, 99, '2026-12-01 10:00:00', 'Genel Kontrol', 350.00);

-- T6. İçinde hayvan bulunan barınağı silmek.
--     Beklenen: Error Code: 1451. Cannot delete or update a parent row: a foreign key constraint fails
DELETE FROM Barinak WHERE BarinakID = 1;

-- T7. Başka tablonun bağlı olduğu Barinak tablosunu tamamen silmek.
--     Beklenen: Error Code: 3730. Cannot drop table 'barinak' referenced by a foreign key constraint
DROP TABLE Barinak;
