use ZAMBAK_KAFE;
go

create procedure sp_UrunListele
as
begin
    select u.UrunID, u.UrunAdi, k.KategoriAdi, u.Fiyat, u.Stok 
    from Urunler u
    inner join Kategoriler k on u.KategoriID = k.KategoriID;
end;
go

create procedure sp_UrunEkle
    @UrunAdi nvarchar(100),
    @Fiyat decimal(10,2),
    @Stok int,
    @KategoriID int
as
begin
    insert into Urunler (UrunAdi, Fiyat, Stok, KategoriID)
    values (@UrunAdi, @Fiyat, @Stok, @KategoriID);
end;
go

create procedure sp_UrunGuncelle
    @UrunID int,
    @UrunAdi nvarchar(100),
    @Fiyat decimal(10,2),
    @Stok int
as
begin
    update Urunler 
    set UrunAdi = @UrunAdi, Fiyat = @Fiyat, Stok = @Stok
    where UrunID = @UrunID;
end;
go

create procedure sp_UrunSil
    @UrunID int
as
begin
    delete from Urunler where UrunID = @UrunID;
end;
go

-- siparis ve masa islemleri
create procedure sp_MasalariGetir
as
begin
    select MasaID, MasaNo, Kapasite, Durum from Masalar;
end;
go

create procedure sp_MasaSiparisEkle
    @MasaID int,
    @MusteriID int,
    @PersonelID int,
    @UrunID int,
    @Adet int
as
begin
    declare @SiparisID int;
    declare @BirimFiyat decimal(10,2);

    select @BirimFiyat = Fiyat from Urunler where UrunID = @UrunID;
    select @SiparisID = SiparisID from Siparisler where MasaID = @MasaID and Durum = 'Aktif';

    if @SiparisID is null
    begin
        insert into Siparisler (MasaID, MusteriID, PersonelID, ToplamTutar, Durum)
        values (@MasaID, @MusteriID, @PersonelID, 0, 'Aktif');
        set @SiparisID = scope_identity();
    end

    insert into SiparisDetay (SiparisID, UrunID, Adet, BirimFiyat)
    values (@SiparisID, @UrunID, @Adet, @BirimFiyat);

    update Siparisler 
    set ToplamTutar = ToplamTutar + (@Adet * @BirimFiyat)
    where SiparisID = @SiparisID;
end;
go

create procedure sp_MasaSiparisDetayGetir
    @MasaID int
as
begin
    select sd.DetayID, u.UrunAdi, sd.Adet, sd.BirimFiyat, (sd.Adet * sd.BirimFiyat) as AraToplam
    from SiparisDetay sd
    inner join Siparisler s on sd.SiparisID = s.SiparisID
    inner join Urunler u on sd.UrunID = u.UrunID
    where s.MasaID = @MasaID and s.Durum = 'Aktif';
end;
go

create procedure sp_HesapKapat
    @MasaID int
as
begin
    update Siparisler 
    set Durum = 'Ödendi' 
    where MasaID = @MasaID and Durum = 'Aktif';
end;
go

-- triggerlar
create trigger trg_MasaDoluYap
on Siparisler
after insert
as
begin
    update Masalar
    set Durum = 'Dolu'
    where MasaID in (select MasaID from inserted where Durum = 'Aktif');
end;
go

create trigger trg_MasaBosYap
on Siparisler
after update
as
begin
    update Masalar
    set Durum = 'Boş'
    where MasaID in (select MasaID from inserted where Durum = 'Ödendi');
end;
go

create trigger trg_StokDus
on SiparisDetay
after insert
as
begin
    update Urunler
    set Urunler.Stok = Urunler.Stok - i.Adet
    from Urunler
    inner join inserted i on Urunler.UrunID = i.UrunID;
end;
go

-- rapor ve ozel sorgular
create procedure sp_EnPahaliUrun
as
begin
    select top 1 UrunAdi, Fiyat from Urunler order by Fiyat desc;
end;
go

create procedure sp_EnCokSatanUrun
as
begin
    select top 1 u.UrunAdi, sum(sd.Adet) as ToplamSatisAdedi
    from SiparisDetay sd
    inner join Urunler u on sd.UrunID = u.UrunID
    group by u.UrunAdi
    order by ToplamSatisAdedi desc;
end;
go

create procedure sp_EnCokHarcayanMusteri
as
begin
    select top 1 m.AdSoyad, sum(s.ToplamTutar) as ToplamHarcama
    from Siparisler s
    inner join Musteriler m on s.MusteriID = m.MusteriID
    where m.MusteriID <> 1
    group by m.AdSoyad
    order by ToplamHarcama desc;
end;
go

-- en ucuz urunu getiren prosedur
create procedure sp_EnUcuzUrun
as
begin
    select top 1 UrunAdi, Fiyat from Urunler order by Fiyat asc;
end;
go

-- toplam ciroyu hesaplayan prosedur
create procedure sp_ToplamCiro
as
begin
    select sum(Adet * BirimFiyat) as ToplamCiro from SiparisDetay;
end;
go
