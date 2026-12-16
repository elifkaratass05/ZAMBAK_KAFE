# ZAMBAK KAFE

Veritabanı Yönetim Sistemleri dersi final projesi için yaptığım kafe otomasyon veritabanı. MSSQL Server kullanarak masa, sipariş, ürün ve stok takibi yapılabilen 7 tablolu bir yapı kurdum.

# Dosyalar

tablolar.sql: Veritabanı, tablolar, ilişkiler ve örnek veriler.

prosedurler ve triggerler.sql: Raporlama ve masa işlemleri için yazdığım prosedürler ve trigger'lar.

test_sorgular.sql: Prosedürleri denediğim test sorguları.

Diyagram.png: SSMS üzerinden oluşturduğum ER diyagramı.

zambak kafe arayuz.html: Projeyi göstermek için hazırladığım basit arayüz.

# Tablolar

Kategoriler, Urunler, Masalar, Musteriler, Personeller, Siparisler, SiparisDetay

# Prosedür ve Trigger'lar

sp_ToplamCiro, sp_EnCokSatanUrun, sp_EnPahaliUrun, sp_EnUcuzUrun

sp_MasaDurumGuncelle, sp_MasalariGetir, sp_MasaSiparisDetayGetir, sp_MasaSiparisEkle

trg_StokDusur: Sipariş eklendiğinde ürün stoğunu otomatik düşürür.

trg_MasaDoluYap: Masaya sipariş açıldığında durumu Dolu yapar.

# Kurulum

Önce tablolar.sql, ardından prosedurler ve triggerler.sql dosyasını SSMS'te çalıştırıp test_sorgular.sql ile test edebilirsiniz. Arayüz için zambak kafe arayuz.html dosyasını tarayıcıda açmanız yeterli.
