--veri ekleme

--Kategori

INSERT INTO Kategori (ad) VALUES
('Elektronik'),('Giyim'),('Kitap'),('Ev & Mutfak'),('Spor'),
('Oyuncak'),('Kozmetik'),('Kýrtasiye'),('Bebek'),('Mobilya'),
('Pet Malzemeleri'),('Saat & Taký'),('Müzik'),('Film & Dizi'),('Otomobil'),
('Bahçe'),('Saðlýk'),('Bilgisayar'),('Telefon'),('Fotoðraf');


--Satýcý

INSERT INTO Satici (ad, adres) VALUES
('TeknoMarket','Ýstanbul'),('ModaEv','Ankara'),('KitapDünyasý','Ýzmir'),
('EvimGüzel','Bursa'),('SporShop','Antalya'),('OyunDünyasý','Ýstanbul'),
('GüzellikMerkezi','Ankara'),('KýrtasiyeDeposu','Ýzmir'),('BebekEvi','Bursa'),
('MobilyaCenter','Antalya'),('PetShop','Ýstanbul'),('TakýSaati','Ankara'),
('MüzikMarket','Ýzmir'),('FilmDizim','Bursa'),('OtoMarket','Antalya'),
('BahçeEv','Ýstanbul'),('SaðlýkMarket','Ankara'),('BilgisayarDünyasý','Ýzmir'),
('TelefonMarket','Bursa'),('FotoMarket','Antalya');


--Urun

INSERT INTO Urun (ad, fiyat, stok, kategori_id, satici_id) VALUES
('Laptop',12000,10,1,1),('T-Shirt',150,50,2,2),('Roman Kitap',80,30,3,3),
('Tencere Seti',350,25,4,4),('Koþu Ayakkabýsý',500,40,5,5),
('Lego Seti',600,15,6,6),('Ruj',120,50,7,7),('Defter',25,100,8,8),
('Bebek Bezi',300,80,9,9),('Koltuk',3500,5,10,10),
('Köpek Mamasý',200,60,11,11),('Kol Saati',750,20,12,12),
('Gitar',1500,10,13,13),('Blu-ray Film',100,30,14,14),
('Oto Lastik',800,25,15,15),('Bahçe Makasý',120,40,16,16),
('Vitamin Seti',200,50,17,17),('Masaüstü Bilgisayar',8000,8,18,18),
('Akýllý Telefon',9000,12,19,19),('Dijital Kamera',7000,7,20,20);


--Musteri

INSERT INTO Musteri (ad, soyad, email, sehir) VALUES
('Ahmet','Yýlmaz','ahmet1@mail.com','Ýstanbul'),
('Ayþe','Demir','ayse1@mail.com','Ankara'),
('Mehmet','Kara','mehmet@mail.com','Ýzmir'),
('Elif','Çelik','elif@mail.com','Bursa'),
('Murat','Ak','murat@mail.com','Antalya'),
('Fatma','Koç','fatma@mail.com','Ýstanbul'),
('Ali','Öztürk','ali@mail.com','Ankara'),
('Zeynep','Yýldýz','zeynep@mail.com','Ýzmir'),
('Can','Demirtaþ','can@mail.com','Bursa'),
('Ece','Aydýn','ece@mail.com','Antalya'),
('Kemal','Taþ','kemal@mail.com','Ýstanbul'),
('Selin','Kaya','selin@mail.com','Ankara'),
('Okan','Öz','okan@mail.com','Ýzmir'),
('Derya','Yýlmaz','derya@mail.com','Bursa'),
('Hakan','Polat','hakan@mail.com','Antalya'),
('Seda','Arslan','seda@mail.com','Ýstanbul'),
('Cem','Doðan','cem@mail.com','Ankara'),
('Bahar','Güneþ','bahar@mail.com','Ýzmir'),
('Serkan','Koç','serkan@mail.com','Bursa'),
('Nazan','Karaca','nazan@mail.com','Antalya');


--Siparis

INSERT INTO Siparis (musteri_id, tarih, toplam_tutar, odeme_turu) VALUES
(1,GETDATE(),12150,'Kredi Kartý'),
(2,GETDATE(),230,'Kapýda Ödeme'),
(3,GETDATE(),350,'Kredi Kartý'),
(4,GETDATE(),500,'Kapýda Ödeme'),
(5,GETDATE(),600,'Kredi Kartý'),
(6,GETDATE(),1200,'Kredi Kartý'),
(7,GETDATE(),900,'Kapýda Ödeme'),
(8,GETDATE(),2500,'Kredi Kartý'),
(9,GETDATE(),300,'Kapýda Ödeme'),
(10,GETDATE(),750,'Kredi Kartý'),
(11,GETDATE(),2000,'Kredi Kartý'),
(12,GETDATE(),450,'Kapýda Ödeme'),
(13,GETDATE(),1600,'Kredi Kartý'),
(14,GETDATE(),100,'Kapýda Ödeme'),
(15,GETDATE(),800,'Kredi Kartý'),
(16,GETDATE(),120,'Kapýda Ödeme'),
(17,GETDATE(),300,'Kredi Kartý'),
(18,GETDATE(),8200,'Kapýda Ödeme'),
(19,GETDATE(),9000,'Kredi Kartý'),
(20,GETDATE(),7000,'Kapýda Ödeme');


--Siparis Detay

INSERT INTO Siparis_Detay (siparis_id, urun_id, adet, fiyat) VALUES
(1,1,1,12000),(1,2,1,150),
(2,2,1,150),(2,3,1,80),
(3,4,1,350),(4,5,1,500),
(5,6,1,600),(6,7,2,240),
(7,8,5,125),(8,9,8,2400),
(9,10,1,3500),(10,11,3,600),
(11,12,2,1500),(12,13,1,1500),
(13,14,1,100),(14,15,1,800),
(15,16,2,240),(16,17,3,600),
(17,18,1,8000),(18,19,1,9000),
(19,20,1,7000),(20,1,1,12000);

-- ----------------------------------------------------------
--stok güncelleme

-- Laptop satýldý, stok güncelle
UPDATE Urun
SET stok = stok - 1
WHERE id = 1;

-- T-Shirt satýldý, stok güncelle
UPDATE Urun
SET stok = stok - 2
WHERE id = 2;

-- Kitap satýldý, stok güncelle
UPDATE Urun
SET stok = stok - 1
WHERE id = 3;

-- ----------------------------------------------------------
--veri güncelleme

-- Müþterinin þehir bilgisini güncelle
UPDATE Musteri
SET sehir = 'Ýzmir'
WHERE id = 2;

-- Ürün fiyatýný güncelle
UPDATE Urun
SET fiyat = 140.00
WHERE ad = 'T-Shirt';

-- -----------------------------------------------------------
--veri silme

-- 1. Sipariþ detaylarýný sil (önce baðýmlý tablo)
DELETE FROM Siparis_Detay
WHERE siparis_id IN (SELECT id FROM Siparis WHERE musteri_id = 2);

-- 2. Sipariþleri sil
DELETE FROM Siparis
WHERE musteri_id = 2;

-- 3. Müþteriyi sil
DELETE FROM Musteri
WHERE id = 2;

-- -----------------------------------------------------------
--tüm tabloyu temizleme

TRUNCATE TABLE Siparis_Detay;
TRUNCATE TABLE Siparis;
TRUNCATE TABLE Urun;
TRUNCATE TABLE Musteri;
TRUNCATE TABLE Satici;
TRUNCATE TABLE Kategori;