--veri sorgulama ve raporlama

--en çok sipariþ veren 5 müþteri
SELECT TOP 5 
    m.id,
    m.ad + ' ' + m.soyad AS Musteri,
    COUNT(s.id) AS SiparisSayisi
FROM Musteri m
JOIN Siparis s ON m.id = s.musteri_id
GROUP BY m.id, m.ad, m.soyad
ORDER BY SiparisSayisi DESC;

--en çok satýlan ürünler
SELECT TOP 10
    u.ad AS Urun,
    SUM(sd.adet) AS ToplamAdet
FROM Urun u
JOIN Siparis_Detay sd ON u.id = sd.urun_id
GROUP BY u.ad
ORDER BY ToplamAdet DESC;

--en yüksek cirosu olan satýcýlar
SELECT TOP 5
    s.ad AS Satici,
    SUM(sd.adet * sd.fiyat) AS Ciro
FROM Satici s
JOIN Urun u ON s.id = u.satici_id
JOIN Siparis_Detay sd ON u.id = sd.urun_id
GROUP BY s.ad
ORDER BY Ciro DESC;

-- ---------------------------------------------
-- aggregate&group by

--þehirlere göre müþteri sayýsý
SELECT sehir, COUNT(*) AS MusteriSayisi
FROM Musteri
GROUP BY sehir
ORDER BY MusteriSayisi DESC;

--kategori bazlý toplam satýþlar
SELECT k.ad AS Kategori, SUM(sd.adet * sd.fiyat) AS ToplamSatis
FROM Kategori k
JOIN Urun u ON k.id = u.kategori_id
JOIN Siparis_Detay sd ON u.id = sd.urun_id
GROUP BY k.ad
ORDER BY ToplamSatis DESC;

--aylara göre sipariþ sayýsý
SELECT YEAR(tarih) AS Yil, MONTH(tarih) AS Ay, COUNT(*) AS SiparisSayisi
FROM Siparis
GROUP BY YEAR(tarih), MONTH(tarih)
ORDER BY Yil, Ay;

-- -----------------------------------------------
--join'ler

--sipariþlerde müþteri bilgisi+ürün bilgisi+satýcý bilgisi
SELECT 
    s.id AS SiparisID,
    m.ad + ' ' + m.soyad AS Musteri,
    u.ad AS Urun,
    sd.adet,
    sd.fiyat,
    sa.ad AS Satici
FROM Siparis_Detay sd
JOIN Siparis s ON sd.siparis_id = s.id
JOIN Musteri m ON s.musteri_id = m.id
JOIN Urun u ON sd.urun_id = u.id
JOIN Satici sa ON u.satici_id = sa.id
ORDER BY s.id;

--hiç satýlmamýþ ürünler
SELECT u.id, u.ad
FROM Urun u
LEFT JOIN Siparis_Detay sd ON u.id = sd.urun_id
WHERE sd.id IS NULL;

--hiç sipariþ vermemiþ müþteriler
SELECT m.id, m.ad + ' ' + m.soyad AS Musteri
FROM Musteri m
LEFT JOIN Siparis s ON m.id = s.musteri_id
WHERE s.id IS NULL;