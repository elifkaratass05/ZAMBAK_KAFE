use ZAMBAK_KAFE;
go

select * from Urunler;
select * from Masalar;
go


insert into Siparisler (MasaID, MusteriID, PersonelID, Tarih, ToplamTutar, Durum)
values (2, 1, 1, getdate(), 0, 'Aktif');
go

insert into SiparisDetay (SiparisID, UrunID, Adet, BirimFiyat)
values (1, 1, 2, 65);
go


select * from Masalar where MasaID = 2;
select * from Urunler where UrunID = 1;
go

exec sp_EnPahaliUrun;
exec sp_EnCokSatanUrun;
exec sp_EnUcuzUrun;
exec sp_ToplamCiro;
go
