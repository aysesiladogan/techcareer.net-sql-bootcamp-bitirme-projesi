--Kategori tablosu
CREATE TABLE Kategori (
    id INT IDENTITY(1,1) PRIMARY KEY,
    ad NVARCHAR(100) NOT NULL
);

--Satici tablosu
CREATE TABLE Satici (
    id INT IDENTITY(1,1) PRIMARY KEY,
    ad NVARCHAR(100) NOT NULL,
    adres NVARCHAR(255)
);

--Urun tablosu
CREATE TABLE Urun (
    id INT IDENTITY(1,1) PRIMARY KEY,
    ad NVARCHAR(100) NOT NULL,
    fiyat DECIMAL(10,2) NOT NULL,
    stok INT NOT NULL,
    kategori_id INT,
    satici_id INT,
    CONSTRAINT FK_Urun_Kategori FOREIGN KEY (kategori_id) REFERENCES Kategori(id),
    CONSTRAINT FK_Urun_Satici FOREIGN KEY (satici_id) REFERENCES Satici(id)
);

--Musteri tablosu
CREATE TABLE Musteri (
    id INT IDENTITY(1,1) PRIMARY KEY,
    ad NVARCHAR(50) NOT NULL,
    soyad NVARCHAR(50) NOT NULL,
    email NVARCHAR(100) UNIQUE NOT NULL,
    sehir NVARCHAR(50),
    kayit_tarihi DATE DEFAULT GETDATE()
);

--Siparis tablosu
CREATE TABLE Siparis (
    id INT IDENTITY(1,1) PRIMARY KEY,
    musteri_id INT,
    tarih DATE DEFAULT GETDATE(),
    toplam_tutar DECIMAL(10,2),
    odeme_turu NVARCHAR(50),
    CONSTRAINT FK_Siparis_Musteri FOREIGN KEY (musteri_id) REFERENCES Musteri(id)
);

--Siparis_Detay tablosu
CREATE TABLE Siparis_Detay (
    id INT IDENTITY(1,1) PRIMARY KEY,
    siparis_id INT,
    urun_id INT,
    adet INT NOT NULL,
    fiyat DECIMAL(10,2) NOT NULL,
    CONSTRAINT FK_SiparisDetay_Siparis FOREIGN KEY (siparis_id) REFERENCES Siparis(id),
    CONSTRAINT FK_SiparisDetay_Urun FOREIGN KEY (urun_id) REFERENCES Urun(id)
);
