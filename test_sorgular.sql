use ZAMBAK_KAFE;
go

-- test oncesi kontrol
select * from Urunler;
select * from Masalar;
go

-- yeni siparis ekleme
insert into Siparisler (MasaID, MusteriID, PersonelID, Tarih, ToplamTutar, Durum)
values (2, 1, 1, getdate(), 0, 'Acik');
go

-- siparis detay ekleme
insert into SiparisDetay (SiparisID, UrunID, Adet, BirimFiyat)
values (1, 1, 2, 65);
go

-- trigger kontrolu
select * from Masalar where MasaID = 2;
select * from Urunler where UrunID = 1;
go

-- prosedurleri calistirma
exec sp_EnPahaliUrun;
exec sp_EnCokSatanUrun;
go
