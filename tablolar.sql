create database ZAMBAK_KAFE;
go
use ZAMBAK_KAFE;
go

create table Kategoriler (
    KategoriID int primary key identity(1,1),
    KategoriAdi nvarchar(50) not null
);

create table Urunler (
    UrunID int primary key identity(1,1),
    UrunAdi nvarchar(100) not null,
    Fiyat decimal(10,2) not null,
    Stok int not null,
    KategoriID int foreign key references Kategoriler(KategoriID)
);

create table Masalar (
    MasaID int primary key identity(1,1),
    MasaNo nvarchar(20) not null,
    Kapasite int not null,
    Durum nvarchar(20) default 'Boş'
);

create table Musteriler (
    MusteriID int primary key identity(1,1),
    AdSoyad nvarchar(100) not null,
    Telefon nvarchar(15)
);

create table Personeller (
    PersonelID int primary key identity(1,1),
    AdSoyad nvarchar(100) not null,
    Gorev nvarchar(50) not null
);

create table Siparisler (
    SiparisID int primary key identity(1,1),
    MasaID int foreign key references Masalar(MasaID),
    MusteriID int foreign key references Musteriler(MusteriID),
    PersonelID int foreign key references Personeller(PersonelID),
    Tarih datetime default getdate(),
    ToplamTutar decimal(10,2) default 0,
    Durum nvarchar(20) default 'Aktif'
);

create table SiparisDetay (
    DetayID int primary key identity(1,1),
    SiparisID int foreign key references Siparisler(SiparisID),
    UrunID int foreign key references Urunler(UrunID),
    Adet int not null,
    BirimFiyat decimal(10,2) not null
);
go

create nonclustered index IX_UrunAdi on Urunler(UrunAdi);
create nonclustered index IX_SiparisDurum on Siparisler(Durum);
go

insert into Kategoriler (KategoriAdi) values ('Sıcak İçecekler'), ('Soğuk İçecekler'), ('Tatlılar'), ('Yiyecekler');

insert into Urunler (UrunAdi, Fiyat, Stok, KategoriID) values 
('Türk Kahvesi', 65, 100, 1),
('Filtre Kahve', 80, 100, 1),
('Latte', 95, 80, 1),
('Ice Americano', 90, 90, 2),
('Limonata', 85, 60, 2),
('Cheesecake', 150, 30, 3),
('Brownie', 135, 25, 3),
('Kaşarlı Tost', 110, 40, 4);

insert into Masalar (MasaNo, Kapasite, Durum) values 
('Masa 1', 2, 'Boş'),
('Masa 2', 4, 'Boş'),
('Masa 3', 4, 'Boş'),
('Masa 4', 6, 'Boş'),
('Bahçe 1', 4, 'Boş');

insert into Musteriler (AdSoyad, Telefon) values 
('Genel Müşteri', '0000000000'),
('Zeynep Yılmaz', '05321112233'),
('Ahmet Kaya', '05442223344'),
('Merve Demir', '05553334455');

insert into Personeller (AdSoyad, Gorev) values 
('Selin Aydın', 'Garson'),
('Emre Çelik', 'Garson'),
('Deniz Öztürk', 'Kasiyer');
go