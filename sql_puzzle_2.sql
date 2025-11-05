CREATE OR REPLACE TABLE products (
  product_id INT,
  product_name VARCHAR(255),
  price DECIMAL(10, 2)
);
INSERT INTO products (product_id, product_name, price) VALUES
(1, 'Apple iPhone 13', 799.00),
(2, 'Samsung Galaxy S21', 999.00),
(3, 'Amazon Echo Dot', 49.99),
(4, 'Sony WH-1000XM4 Headphones', 348.00),
(5, 'Dell XPS 13 Laptop', 1199.00),
(6, 'Google Nest Thermostat', 129.99),
(7, 'Fitbit Charge 4', 149.95);
SELECT
    --*,
    CASE 
        WHEN price < 100 THEN 'LOW PRICE'
        WHEN price BETWEEN 100 AND 500 THEN 'MEDIUM PRICE'
        ELSE 'HIGH PRICE'
    END AS PRICE_CATEGORY,
    COUNT(*) AS NUMBER_OF_PRODUCTS
FROM products
GROUP BY PRICE_CATEGORY
ORDER BY NUMBER_OF_PRODUCTS DESC;
