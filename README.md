# PatiYuva – Hayvan Barınağı ve Sahiplendirme Takip Veri Tabanı

Doğuş Üniversitesi MYO · Bilgisayar Programcılığı · **Veri Tabanı Yönetim Sistemleri** dersi uygulaması.

PatiYuva; barınaklara kabul edilen kedi ve köpekleri, her hayvanın sağlık kartını (mikroçip, kilo, aşı, kısırlaştırma), veteriner muayenelerini ve sahiplendirme bilgilerini tek bir ilişkisel veri tabanında toplar. Barınak yöneticisi aşısı eksik hayvanları, kısırlaştırma planını, veteriner yoğunluğunu, barınak bazında sağlık giderini ve yuva bekleyen hayvanları SQL raporlarıyla görebilir.

## Tablolar (3NF)

| Tablo | Birincil anahtar | Yabancı anahtar | İlişki |
|---|---|---|---|
| Barinak | BarinakID | – | – |
| Sahiplenici | SahipID | – | – |
| Veteriner | VeterinerID | – | – |
| Hayvan | HayvanID | BarinakID → Barinak, SahipID → Sahiplenici | Barinak 1–n Hayvan, Sahiplenici 1–n Hayvan |
| SaglikKarti | HayvanID | HayvanID → Hayvan | Hayvan 1–1 SaglikKarti |
| Muayene | MuayeneID | HayvanID → Hayvan, VeterinerID → Veteriner | Hayvan n–m Veteriner |

## Klasörler

```
sql/
  01_tablo_olusturma.sql     CREATE DATABASE, CREATE TABLE (PK/FK)
  02_veri_ekleme.sql         INSERT INTO (60 kayıt)
  03_sorgular.sql            26 rapor sorgusu (WHERE, GROUP BY, HAVING, JOIN ...)
  04_tablo_guncelleme.sql    ALTER, UPDATE, DELETE, RENAME, DROP
  05_kisit_testleri.sql      Bilerek hatalı veriyle PK/FK testleri
  PatiYuva_Tum_Kodlar.sql    01–04 tek dosyada
diyagram/                    ER diyagramı, mantıksal model, Diyagramlar.html
ekran_ciktilari/             MySQL Workbench ekran görüntüleri (R1–R26, G, T)
rapor/                       Uygulama raporu (Word ve PDF)
sunum/                       Sunum (PowerPoint ve PDF)
logo/                        Proje logosu
```

## Çalıştırma (MySQL Workbench)

1. `01_tablo_olusturma.sql` dosyasını açıp şimşek simgesiyle çalıştırın. Dosya önce eski `PatiYuvaDB`'yi sildiği için tekrar tekrar çalıştırılabilir.
2. Sırasıyla `02`, `03`, `04` dosyalarını çalıştırın (ya da sadece `PatiYuva_Tum_Kodlar.sql`).
3. `05_kisit_testleri.sql` bilerek hata verir. Komutları tek tek (imleç satırdayken Ctrl + Enter) çalıştırıp hata mesajlarını görün.

> Not: MySQL FULL OUTER JOIN desteklemediği için `03` dosyasındaki R23 sorgusu yorum satırı olarak bırakıldı.
