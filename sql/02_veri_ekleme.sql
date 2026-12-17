-- =============================================================
-- PatiYuva - 02: Örnek verilerin eklenmesi (INSERT INTO)
-- Sıra önemlidir: önce bağımsız tablolar, sonra yabancı anahtarlı tablolar.
-- =============================================================
USE PatiYuvaDB;

-- Barınaklar
INSERT INTO Barinak VALUES (1, 'Kadıköy Pati Evi', 'Kadıköy', 60, '2163450011');
INSERT INTO Barinak VALUES (2, 'Üsküdar Can Dostlar', 'Üsküdar', 45, '2164120022');
INSERT INTO Barinak VALUES (3, 'Bornova Sokak Dostları', 'Bornova', 80, '2323880033');

-- Sahipleniciler (7 numaralı kişinin başvurusu henüz sonuçlanmadı, hayvanı yok)
INSERT INTO Sahiplenici VALUES (1, 'Mert', 'Yıldız', '5321110101', 'mert.yildiz@gmail.com', 'İstanbul', '2026-09-03');
INSERT INTO Sahiplenici VALUES (2, 'Deniz', 'Karaoğlu', '5332220202', 'deniz.k@hotmail.com', 'İstanbul', '2026-09-15');
INSERT INTO Sahiplenici VALUES (3, 'Ece', 'Şahin', '5443330303', 'ece.sahin@outlook.com', 'İzmir', '2026-10-02');
INSERT INTO Sahiplenici VALUES (4, 'Onur', 'Çelik', '5354440404', 'onurcelik@gmail.com', 'Ankara', '2026-10-10');
INSERT INTO Sahiplenici VALUES (5, 'Gizem', 'Kocaoğlu', '5365550505', 'gizem.koca@hotmail.com', 'İzmir', '2026-10-21');
INSERT INTO Sahiplenici VALUES (6, 'Tolga', 'Aksoy', '5056660606', 'tolga.aksoy@yandex.com', 'Bursa', '2026-11-05');
INSERT INTO Sahiplenici VALUES (7, 'Selin', 'Yurt', '5427770707', 'selin.yurt@gmail.com', 'İstanbul', '2026-11-28');

-- Veteriner hekimler
INSERT INTO Veteriner VALUES (1, 'Elif', 'Arslan', 'Genel Muayene', '5301234501');
INSERT INTO Veteriner VALUES (2, 'Burak', 'Kılıç', 'Cerrahi', '5301234502');
INSERT INTO Veteriner VALUES (3, 'Zeynep', 'Aydoğan', 'Dahiliye', '5301234503');
INSERT INTO Veteriner VALUES (4, 'Can', 'Öztürk', 'Diş Sağlığı', '5301234504');

-- Hayvanlar (SahipID ve SahiplenmeTarihi NULL ise hayvan hâlâ barınaktadır)
INSERT INTO Hayvan VALUES (101, 1, 1, 'Pamuk', 'Kedi', 'Van Kedisi', 'D', 14, '2026-06-12', '2026-09-10');
INSERT INTO Hayvan VALUES (102, 1, NULL, 'Karamel', 'Köpek', 'Golden Retriever', 'E', 30, '2026-07-01', NULL);
INSERT INTO Hayvan VALUES (103, 1, 2, 'Minnoş', 'Kedi', 'Tekir', 'D', 8, '2026-08-05', '2026-09-20');
INSERT INTO Hayvan VALUES (104, 1, NULL, 'Duman', 'Kedi', 'British Shorthair', 'E', 20, '2026-08-19', NULL);
INSERT INTO Hayvan VALUES (105, 1, NULL, 'Kömür', 'Kedi', 'Tekir', 'E', 4, '2026-10-02', NULL);
INSERT INTO Hayvan VALUES (106, 2, 4, 'Boncuk', 'Köpek', 'Terrier', 'D', 18, '2026-07-14', '2026-10-15');
INSERT INTO Hayvan VALUES (107, 2, NULL, 'Zeytin', 'Köpek', 'Kangal', 'E', 40, '2026-08-01', NULL);
INSERT INTO Hayvan VALUES (108, 2, NULL, 'Fındık', 'Kedi', 'Scottish Fold', 'D', 10, '2026-09-09', NULL);
INSERT INTO Hayvan VALUES (109, 2, 6, 'Lokum', 'Kedi', 'Tekir', 'D', 6, '2026-09-25', '2026-11-08');
INSERT INTO Hayvan VALUES (110, 3, 3, 'Paşa', 'Köpek', 'Golden Retriever', 'E', 24, '2026-06-30', '2026-10-05');
INSERT INTO Hayvan VALUES (111, 3, NULL, 'Kuki', 'Köpek', 'Terrier', 'D', 12, '2026-08-22', NULL);
INSERT INTO Hayvan VALUES (112, 3, 5, 'Tarçın', 'Kedi', 'Van Kedisi', 'E', 16, '2026-09-01', '2026-10-25');
INSERT INTO Hayvan VALUES (113, 3, NULL, 'Bulut', 'Köpek', 'Sokak Köpeği', 'E', 36, '2026-10-11', NULL);
INSERT INTO Hayvan VALUES (114, 3, NULL, 'Mavi', 'Kedi', 'British Shorthair', 'D', 9, '2026-11-03', NULL);

-- Sağlık kartları (her hayvana bir kart: Kisir 1 = kısırlaştırılmış, 0 = değil)
INSERT INTO SaglikKarti VALUES (101, '900108000011001', 4.2, 1, 'Tam', '2026-11-20');
INSERT INTO SaglikKarti VALUES (102, '900108000011002', 31.5, 1, 'Tam', '2026-11-18');
INSERT INTO SaglikKarti VALUES (103, '900108000011003', 2.8, 1, 'Tam', '2026-11-25');
INSERT INTO SaglikKarti VALUES (104, '900108000011004', 5.6, 0, 'Eksik', '2026-10-30');
INSERT INTO SaglikKarti VALUES (105, '900108000011005', 1.9, 0, 'Eksik', '2026-11-27');
INSERT INTO SaglikKarti VALUES (106, '900108000011006', 8.4, 1, 'Tam', '2026-11-02');
INSERT INTO SaglikKarti VALUES (107, '900108000011007', 46.0, 0, 'Tam', '2026-11-10');
INSERT INTO SaglikKarti VALUES (108, '900108000011008', 3.1, 0, 'Eksik', '2026-11-15');
INSERT INTO SaglikKarti VALUES (109, '900108000011009', 2.6, 1, 'Tam', '2026-11-06');
INSERT INTO SaglikKarti VALUES (110, '900108000011010', 29.8, 1, 'Tam', '2026-10-04');
INSERT INTO SaglikKarti VALUES (111, '900108000011011', 7.2, 1, 'Eksik', '2026-11-21');
INSERT INTO SaglikKarti VALUES (112, '900108000011012', 5.0, 1, 'Tam', '2026-10-24');
INSERT INTO SaglikKarti VALUES (113, '900108000011013', 24.3, 0, 'Eksik', '2026-11-29');
INSERT INTO SaglikKarti VALUES (114, '900108000011014', 3.4, 0, 'Tam', '2026-11-30');

-- Muayeneler (Hayvan n - m Veteriner)
INSERT INTO Muayene VALUES (1, 101, 1, '2026-06-13 10:00:00', 'Genel Kontrol', 350.00);
INSERT INTO Muayene VALUES (2, 101, 2, '2026-07-02 11:30:00', 'Kısırlaştırma', 1800.00);
INSERT INTO Muayene VALUES (3, 102, 1, '2026-07-02 14:00:00', 'Genel Kontrol', 350.00);
INSERT INTO Muayene VALUES (4, 102, 3, '2026-08-10 09:30:00', 'Kan Tahlili', 750.00);
INSERT INTO Muayene VALUES (5, 103, 1, '2026-08-06 10:15:00', 'Aşı', 400.00);
INSERT INTO Muayene VALUES (6, 103, 2, '2026-08-20 13:00:00', 'Kısırlaştırma', 1800.00);
INSERT INTO Muayene VALUES (7, 104, 4, '2026-09-01 15:00:00', 'Diş Temizliği', 900.00);
INSERT INTO Muayene VALUES (8, 106, 1, '2026-07-15 10:00:00', 'Aşı', 400.00);
INSERT INTO Muayene VALUES (9, 106, 2, '2026-08-05 12:00:00', 'Kısırlaştırma', 2200.00);
INSERT INTO Muayene VALUES (10, 107, 3, '2026-08-03 16:00:00', 'Kan Tahlili', 750.00);
INSERT INTO Muayene VALUES (11, 108, 1, '2026-09-10 11:00:00', 'Genel Kontrol', 350.00);
INSERT INTO Muayene VALUES (12, 109, 1, '2026-09-26 10:30:00', 'Aşı', 400.00);
INSERT INTO Muayene VALUES (13, 110, 3, '2026-07-05 09:00:00', 'Dahiliye Kontrolü', 600.00);
INSERT INTO Muayene VALUES (14, 110, 2, '2026-07-20 14:30:00', 'Kısırlaştırma', 2200.00);
INSERT INTO Muayene VALUES (15, 111, 1, '2026-08-23 10:00:00', 'Aşı', 400.00);
INSERT INTO Muayene VALUES (16, 112, 4, '2026-09-03 15:30:00', 'Diş Temizliği', 900.00);
INSERT INTO Muayene VALUES (17, 113, 3, '2026-10-12 11:00:00', 'Kan Tahlili', 750.00);
INSERT INTO Muayene VALUES (18, 105, 1, '2026-10-03 09:45:00', 'Genel Kontrol', 350.00);
