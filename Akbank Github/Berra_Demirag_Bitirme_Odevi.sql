CREATE TABLE customers (
    customer_id   INT PRIMARY KEY,
    signup_date   DATE,
    city          VARCHAR(50),
    age           INT,
    income_group  VARCHAR(20),
    gender        VARCHAR(10)
);
select * from Customers

CREATE TABLE orders (
    order_id      INT PRIMARY KEY,
    customer_id   INT NOT NULL REFERENCES customers(customer_id),
    order_date    DATE,
    order_hour    SMALLINT,
    total_amount  DECIMAL(12,2),
    category      VARCHAR(30)
);
select * from orders
--DROP TABLE IF EXISTS orders;
--DROP TABLE IF EXISTS customers;

CREATE VIEW vw_satis_analiz AS
SELECT
    o.order_id,
    o.customer_id,
    o.order_date,
    o.order_hour,
    o.total_amount,
    o.category,
    c.signup_date,
    c.city,
    c.age,
    c.income_group,
    c.gender
FROM orders o
INNER JOIN Customers c
    ON o.customer_id = c.customer_id;

SELECT COUNT(*) AS satir_sayisi FROM vw_satis_analiz;

SELECT SUM(total_amount) FROM orders;
	
	
	
SELECT TOP 5
   city,
   ROUND(SUM(total_amount), 2) AS toplam_ciro,
   COUNT(*) AS siparis_sayisi
FROM vw_satis_analiz
GROUP BY city
ORDER BY toplam_ciro DESC;

SELECT
    order_hour AS saat,
    COUNT(*) AS siparis_sayisi
FROM vw_satis_analiz
GROUP BY order_hour
ORDER BY order_hour;

SELECT
    category,
    ROUND(AVG(total_amount), 2) AS ortalama_harcama,
    COUNT(*) AS siparis_sayisi
FROM vw_satis_analiz
GROUP BY category
ORDER BY ortalama_harcama DESC;
