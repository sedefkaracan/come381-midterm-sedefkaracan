\# NULL Deneyleri



\## Deney 1: COUNT ve NULL



Sorgu:

SELECT COUNT(\*), COUNT(phone) FROM customer;



Tahmin:

Toplam müşteri sayısının telefon numarası bulunan

müşteri sayısından fazla olacağını düşündüm.



Gerçek sonuç:

COUNT(\*) = 8

COUNT(phone) = 5



Yorum:

COUNT(\*) bütün kayıtları sayarken COUNT(phone)

NULL değerleri saymaz. Üç müşterinin telefon

numarası bulunmamaktadır.



\## Deney 2: AVG ve NULL



Sorgu:

SELECT AVG(age), SUM(age) / COUNT(\*) FROM customer;



Tahmin:

NULL yaş değerleri nedeniyle iki hesaplamanın

farklı sonuç vereceğini düşündüm.



Gerçek sonuç:

AVG(age) = 20.8333333333333333

SUM(age) / COUNT(\*) = 15



Yorum:

AVG(age) NULL değerleri hesaba katmaz.

İkinci hesaplama bütün müşterileri paydaya dahil

eder. Tam sayı bölmesi de sonucu etkiler.

