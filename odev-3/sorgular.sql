-- Q1: 50 TL üzerindeki ürünler
-- Ne işe yarar: Yüksek fiyatlı ürünleri belirler.
SELECT name, price
FROM product
WHERE price > 50
ORDER BY price DESC;

-- Q2: YBS müşterileri
-- Ne işe yarar: YBS müşterilerini alfabetik olarak gösterir.
SELECT full_name
FROM customer
WHERE department = 'YBS'
ORDER BY full_name ASC;

-- Q3: Sipariş ve müşteri bilgileri
-- Ne işe yarar: Siparişlerin kime ait olduğunu gösterir.
SELECT o.order_id, o.order_date, c.full_name
FROM orders o
INNER JOIN customer c
ON o.customer_id = c.customer_id
ORDER BY o.order_id;

-- Q4: Siparişlerdeki ürünler ve adetleri
-- Ne işe yarar: Sipariş edilen ürünlerin miktarını gösterir.
SELECT p.name, oi.quantity
FROM order_item oi
INNER JOIN product p
ON oi.product_id = p.product_id
ORDER BY oi.order_id, oi.product_id;

-- Q5: Müşteri başına sipariş sayısı
-- Ne işe yarar: Müşterilerin sipariş sıklığını gösterir.
SELECT c.full_name, COUNT(o.order_id) AS siparis_sayisi
FROM customer c
LEFT JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.full_name
ORDER BY c.full_name;

-- Q6: Kategorilere göre ortalama fiyat
-- Ne işe yarar: Kategorilerin fiyatlarını karşılaştırmayı sağlar.
SELECT category, AVG(price) AS ortalama_fiyat
FROM product
GROUP BY category;