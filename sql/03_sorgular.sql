-- =============================================================
-- PatiYuva - 03: Rapor sorguları (SELECT)
-- Her sorgunun üstünde barınak yönetiminin ihtiyacı yazılıdır.
-- =============================================================
USE PatiYuvaDB;

-- R1. Tüm barınakların bilgileri.
SELECT * FROM Barinak;

-- R2. Veteriner hekimlerin adı, soyadı ve uzmanlık alanı.
SELECT Ad, Soyad, Uzmanlik FROM Veteriner;

-- R3. Barınaklardaki ve sahiplendirilmiş tüm kediler (WHERE).
SELECT HayvanID, Ad, Cins, YasAy FROM Hayvan WHERE Tur = 'Kedi';

-- R4. Dişi köpekler (AND).
SELECT HayvanID, Ad, Cins, BarinakID
FROM Hayvan
WHERE Tur = 'Köpek' AND Cinsiyet = 'D';

-- R5. Sağlık takibi: aşısı tam OLMAYAN veya 3 kg'dan hafif hayvanlar,
--     kilosu en düşükten başlayarak (!=, OR, ORDER BY ASC).
SELECT HayvanID, CipNo, Kilo, AsiDurumu
FROM SaglikKarti
WHERE AsiDurumu != 'Tam' OR Kilo < 3
ORDER BY Kilo ASC;

-- R6. Barınaklar kapasiteye göre büyükten küçüğe, Türkçe başlıklarla (AS, ORDER BY DESC).
SELECT BarinakAdi AS Barinak_Adi, Ilce, Kapasite AS Hayvan_Kapasitesi
FROM Barinak
ORDER BY Kapasite DESC;

-- R7. Bugüne kadar kaç muayene yapıldı? (COUNT)
SELECT COUNT(*) AS Toplam_Muayene FROM Muayene;

-- R8. Toplam veteriner gideri ve muayene başına ortalama ücret (SUM, AVG).
SELECT SUM(Ucret) AS Toplam_Gider, AVG(Ucret) AS Ortalama_Ucret FROM Muayene;

-- R9. Barınaktaki en genç ve en yaşlı hayvanın yaşı, ay olarak (MIN, MAX).
SELECT MIN(YasAy) AS En_Genc_Ay, MAX(YasAy) AS En_Yasli_Ay FROM Hayvan;

-- R10. Türlere göre hayvan sayısı (GROUP BY).
SELECT Tur, COUNT(*) AS Hayvan_Sayisi
FROM Hayvan
GROUP BY Tur;

-- R11. EN YOĞUN VETERİNERLER: 4 ve daha fazla muayene yapmış veterinerlerin
--      muayene sayısı ve toplam ücreti, ücrete göre çoktan aza (GROUP BY, HAVING, ORDER BY).
SELECT VeterinerID, COUNT(*) AS Muayene_Sayisi, SUM(Ucret) AS Toplam_Ucret
FROM Muayene
GROUP BY VeterinerID
HAVING COUNT(*) >= 4
ORDER BY Toplam_Ucret DESC;

-- R12. Kısırlaştırma planı (WHERE + HAVING): sadece dişi hayvanlar sayılarak,
--      2'den fazla dişi hayvanı olan barınaklar.
SELECT BarinakID, COUNT(*) AS Disi_Hayvan_Sayisi
FROM Hayvan
WHERE Cinsiyet = 'D'
GROUP BY BarinakID
HAVING COUNT(*) > 2;

-- R13. Yaşı 6 ile 18 ay arasında (6 ve 18 dahil) olan hayvanlar (BETWEEN).
SELECT Ad, Tur, YasAy FROM Hayvan WHERE YasAy BETWEEN 6 AND 18;

-- R14. İzmir veya Ankara'dan başvuran sahipleniciler (IN).
SELECT Ad, Soyad, Sehir FROM Sahiplenici WHERE Sehir IN ('İzmir', 'Ankara');

-- R15. Adı 'K' harfiyle başlayan hayvanlar (LIKE 'x%').
SELECT HayvanID, Ad, Tur FROM Hayvan WHERE Ad LIKE 'K%';

-- R16. Adının ikinci harfi 'u' olan hayvanlar (LIKE '_x%').
SELECT HayvanID, Ad FROM Hayvan WHERE Ad LIKE '_u%';

-- R17. E-posta adresi gmail OLMAYAN sahipleniciler (NOT LIKE).
SELECT Ad, Soyad, Eposta FROM Sahiplenici WHERE Eposta NOT LIKE '%gmail%';

-- R18. Barınaklarda hangi cinsler var? Her cins bir kez (DISTINCT).
SELECT DISTINCT Cins FROM Hayvan;

-- R19. En pahalı 3 muayene ve %20 KDV eklenmiş tutarları (matematik işlem, LIMIT).
SELECT MuayeneID, Islem, Ucret, (Ucret * 1.20) AS KDV_Dahil
FROM Muayene
ORDER BY Ucret DESC
LIMIT 3;

-- R20. INNER JOIN: Sahiplendirilmiş hayvanlar ve yeni sahipleri.
SELECT Hayvan.Ad AS Hayvan, Hayvan.Tur, Sahiplenici.Ad, Sahiplenici.Soyad
FROM Hayvan
INNER JOIN Sahiplenici
ON Hayvan.SahipID = Sahiplenici.SahipID;

-- R21. LEFT JOIN: TÜM hayvanlar; henüz sahiplenilmeyenlerde sahip bilgisi NULL görünür.
SELECT Hayvan.Ad AS Hayvan, Hayvan.Tur, Sahiplenici.Ad, Sahiplenici.Soyad
FROM Hayvan
LEFT JOIN Sahiplenici
ON Hayvan.SahipID = Sahiplenici.SahipID;

-- R22. RIGHT JOIN: TÜM sahipleniciler; başvurusu bekleyen (hayvanı olmayan) kişi de listede.
SELECT Hayvan.Ad AS Hayvan, Hayvan.Tur, Sahiplenici.Ad, Sahiplenici.Soyad
FROM Hayvan
RIGHT JOIN Sahiplenici
ON Hayvan.SahipID = Sahiplenici.SahipID;

-- R23. FULL OUTER JOIN: eşleşen ve eşleşmeyen tüm hayvan ve sahipleniciler.
--      MySQL bu komutu desteklemez; çalıştırılırsa hata verir ve dosyanın kalanı durur.
--      Bu yüzden yorum satırı olarak bırakıldı. Destekleyen bir sistemde (örn. SQL Server)
--      denemek için satır başlarındaki "-- " işaretlerini silin.
-- SELECT Hayvan.Ad AS Hayvan, Hayvan.Tur, Sahiplenici.Ad, Sahiplenici.Soyad
-- FROM Hayvan
-- FULL OUTER JOIN Sahiplenici
-- ON Hayvan.SahipID = Sahiplenici.SahipID;

-- R24. Kısırlaştırılmamış hayvanlar hangi barınakta? (JOIN + WHERE)
SELECT Hayvan.BarinakID, Hayvan.Ad, Hayvan.Tur, SaglikKarti.Kilo
FROM SaglikKarti
INNER JOIN Hayvan
ON SaglikKarti.HayvanID = Hayvan.HayvanID
WHERE SaglikKarti.Kisir = 0;

-- R25. KARMAŞIK RAPOR - Barınak bazında veteriner gideri: muayeneleri hayvanlarla
--      birleştir, barınağa göre grupla, gideri 4500 TL'yi geçen barınakları
--      gidere göre azalan sırada göster (JOIN + GROUP BY + HAVING + ORDER BY).
SELECT Hayvan.BarinakID, COUNT(*) AS Muayene_Sayisi, SUM(Muayene.Ucret) AS Toplam_Gider
FROM Muayene
INNER JOIN Hayvan
ON Muayene.HayvanID = Hayvan.HayvanID
GROUP BY Hayvan.BarinakID
HAVING SUM(Muayene.Ucret) > 4500
ORDER BY Toplam_Gider DESC;

-- R26. KARMAŞIK RAPOR - Türe göre sağlık harcaması: muayeneleri hayvanlarla birleştir,
--      kedi ve köpekler için muayene sayısı ve ortalama ücreti göster.
SELECT Hayvan.Tur, COUNT(*) AS Muayene_Sayisi, AVG(Muayene.Ucret) AS Ortalama_Ucret
FROM Muayene
INNER JOIN Hayvan
ON Muayene.HayvanID = Hayvan.HayvanID
GROUP BY Hayvan.Tur
ORDER BY Muayene_Sayisi DESC;
