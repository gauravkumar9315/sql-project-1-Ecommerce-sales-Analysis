
DROP TABLE ORDERS ;
CREATE TABLE ORDERS(
ORDER_ID INT,
ORDER_DATE DATE,
CUSTOMER_NAME VARCHAR(50),
CITY VARCHAR (50),
PRODUCT VARCHAR(50),
CATEGORY VARCHAR(50),
QUANTITY INT,
PRICE NUMERIC(10,2)
);

INSERT INTO orders VALUES
(1,'2025-01-02','Rahul','Delhi','Laptop','Electronics',1,55000),
(2,'2025-01-03','Aman','Mumbai','Mouse','Electronics',2,700),
(3,'2025-01-05','Priya','Delhi','Shoes','Fashion',1,2500),
(4,'2025-01-08','Riya','Jaipur','Bag','Fashion',2,1500),
(5,'2025-01-10','Rohit','Delhi','Mobile','Electronics',1,22000),
(6,'2025-01-11','Neha','Pune','Watch','Accessories',1,3500),
(7,'2025-01-12','Amit','Mumbai','Keyboard','Electronics',1,1800),
(8,'2025-01-14','Simran','Delhi','T-Shirt','Fashion',3,900),
(9,'2025-01-16','Karan','Pune','Headphones','Electronics',2,2500),
(10,'2025-01-18','Anjali','Jaipur','Handbag','Fashion',1,3200);

SELECT * FROM ORDERS;

SELECT DISTINCT CITY
FROM ORDERS;

SELECT *FROM ORDERS
WHERE CITY='Mumbai';

SELECT CATEGORY,
COUNT(*) AS TOTAL_ORDERS
FROM ORDERS
GROUP BY CATEGORY;

SELECT CITY,
SUM(PRICE*QUANTITY) AS TOTAL_SALES
FROM ORDERS
GROUP BY CITY;

SELECT AVG(PRICE)
FROM ORDERS;

SELECT PRODUCT,PRICE
FROM ORDERS
WHERE PRICE> 20000;

SELECT * FROM ORDERS
WHERE PRICE>(SELECT AVG(PRICE)
FROM ORDERS);

 SELECT CITY,CUSTOMER_NAME,PRODUCT
 FROM ORDERS
 WHERE City='Delhi'

SELECT product,price
From Orders
order by price asc
limit 3;
 