\set VERBOSITY verbose

BEGIN;

-- DML 1: Fiyat artisi

SELECT name, price FROM product
WHERE category = U&'S\0131cak \0130\00E7ecek';

UPDATE product
SET price = price + 5
WHERE category = U&'S\0131cak \0130\00E7ecek';

SELECT name, price FROM product
WHERE category = U&'S\0131cak \0130\00E7ecek';

-- DML 2: Foreign key ihlali

INSERT INTO order_item (order_id, product_id, quantity)
VALUES (1, 999, 1);

ROLLBACK;

-- Geri alma kontrolu

SELECT name, price FROM product
WHERE category = U&'S\0131cak \0130\00E7ecek';

SELECT COUNT(*) FROM order_item;