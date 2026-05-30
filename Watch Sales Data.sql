-- ========================================================
-- PROJECT: Watch Sales ANALYTICS
-- DESCRIPTION: Database Creation, Clean Data Insertion, and Analytic Queries
-- ========================================================

-- 1. DROP TABLE IF EXISTS (Clean re-run)
DROP TABLE IF EXISTS watch_sales;

-- 2. CREATE TABLE WITH DATA INTEGRITY CONSTRAINTS
CREATE TABLE watch_sales (
    transaction_id VARCHAR(20) PRIMARY KEY,
    brand VARCHAR(50) NOT NULL,
    city VARCHAR(50) NOT NULL,
    customer_rating DECIMAL(2,1) CHECK (customer_rating BETWEEN 0 AND 5),
    customer_name VARCHAR(100) NOT NULL,
    customer_age INT CHECK (customer_age >= 18),
    payment_method VARCHAR(30) NOT NULL,
    sale_date DATE NOT NULL,
    watch_model VARCHAR(100) NOT NULL,
    price_per_unit DECIMAL(10,2) NOT NULL,
    units_sold INT NOT NULL,
    total_amount DECIMAL(12,2) GENERATED ALWAYS AS (price_per_unit * units_sold) STORED
);

-- 3. INSERT DATA (FULL 150 ROWS)
INSERT INTO watch_sales (
    transaction_id, brand, city, customer_rating, customer_name,
    customer_age, payment_method, sale_date, watch_model,
    price_per_unit, units_sold
) VALUES

('TXN0001','Rolex','Mumbai',4.8,'Rahul Sharma',35,'Credit Card','2025-01-01','Submariner',850000,1),
('TXN0002','Casio','Delhi',4.5,'Priya Verma',28,'UPI','2025-01-02','G-Shock GA-2100',9500,2),
('TXN0003','Titan','Bangalore',4.2,'Amit Kumar',42,'Debit Card','2025-01-03','Edge',12000,1),
('TXN0004','Fossil','Chennai',4.7,'Sneha Patel',31,'Cash','2025-01-04','Gen 6 Smartwatch',18000,1),
('TXN0005','Seiko','Pune',4.9,'Vikram Singh',39,'Net Banking','2025-01-05','Prospex',45000,3),
('TXN0006','Citizen','Hyderabad',4.4,'Neha Joshi',26,'UPI','2025-01-06','Eco-Drive',22000,2),
('TXN0007','Tissot','Kolkata',4.6,'Arjun Mehta',33,'Credit Card','2025-01-07','PRX',65000,1),
('TXN0008','Timex','Ahmedabad',4.1,'Kiran Shah',29,'Cash','2025-01-08','Expedition',7500,2),
('TXN0009','Omega','Jaipur',4.9,'Rohit Jain',45,'Debit Card','2025-01-09','Speedmaster',620000,1),
('TXN0010','Tag Heuer','Surat',4.8,'Pooja Desai',37,'Net Banking','2025-01-10','Carrera',310000,1),

('TXN0011','Rolex','Mumbai',4.7,'Manish Gupta',41,'Credit Card','2025-01-11','Datejust',780000,1),
('TXN0012','Casio','Delhi',4.3,'Anjali Singh',24,'UPI','2025-01-12','Edifice',12000,2),
('TXN0013','Titan','Bangalore',4.5,'Sanjay Rao',36,'Debit Card','2025-01-13','Neo',8500,3),
('TXN0014','Fossil','Chennai',4.6,'Ritu Kapoor',32,'Cash','2025-01-14','Machine',14500,1),
('TXN0015','Seiko','Pune',4.8,'Deepak Nair',38,'Net Banking','2025-01-15','Presage',52000,1),
('TXN0016','Citizen','Hyderabad',4.2,'Asha Reddy',27,'UPI','2025-01-16','Promaster',28000,2),
('TXN0017','Tissot','Kolkata',4.9,'Vivek Das',43,'Credit Card','2025-01-17','Seastar',72000,1),
('TXN0018','Timex','Ahmedabad',4.0,'Nitin Patel',30,'Cash','2025-01-18','Weekender',4500,4),
('TXN0019','Omega','Jaipur',5.0,'Harsh Agarwal',48,'Debit Card','2025-01-19','Seamaster',710000,1),
('TXN0020','Tag Heuer','Surat',4.7,'Meera Shah',34,'Net Banking','2025-01-20','Formula 1',195000,1),

('TXN0021','Rolex','Mumbai',4.8,'Akash Verma',40,'Credit Card','2025-01-21','Explorer',690000,1),
('TXN0022','Casio','Delhi',4.4,'Simran Kaur',25,'UPI','2025-01-22','Baby-G',8500,2),
('TXN0023','Titan','Bangalore',4.3,'Prakash Iyer',39,'Debit Card','2025-01-23','Raga',9500,1),
('TXN0024','Fossil','Chennai',4.7,'Divya Menon',29,'Cash','2025-01-24','Grant',16500,2),
('TXN0025','Seiko','Pune',4.9,'Karthik Rao',44,'Net Banking','2025-01-25','Astron',135000,1),
('TXN0026','Citizen','Hyderabad',4.1,'Lavanya Reddy',23,'UPI','2025-01-26','Tsuyosa',31000,1),
('TXN0027','Tissot','Kolkata',4.8,'Abhishek Sen',35,'Credit Card','2025-01-27','Le Locle',58000,1),
('TXN0028','Timex','Ahmedabad',4.2,'Jay Patel',28,'Cash','2025-01-28','Ironman',6200,3),
('TXN0029','Omega','Jaipur',5.0,'Yash Gupta',50,'Debit Card','2025-01-29','Constellation',540000,1),
('TXN0030','Tag Heuer','Surat',4.6,'Nisha Desai',31,'Net Banking','2025-01-30','Aquaracer',225000,1),

('TXN0031','Rolex','Mumbai',4.9,'Gaurav Sharma',46,'Credit Card','2025-01-31','Yacht-Master',980000,1),
('TXN0032','Casio','Delhi',4.5,'Tina Arora',27,'UPI','2025-02-01','Pro Trek',15500,2),
('TXN0033','Titan','Bangalore',4.4,'Ramesh Bhat',37,'Debit Card','2025-02-02','Octane',14000,1),
('TXN0034','Fossil','Chennai',4.6,'Swati Pillai',33,'Cash','2025-02-03','Townsman',17500,1),
('TXN0035','Seiko','Pune',4.8,'Aditya Kulkarni',42,'Net Banking','2025-02-04','5 Sports',29000,2),
('TXN0036','Citizen','Hyderabad',4.3,'Pallavi Rao',26,'UPI','2025-02-05','Series 8',89000,1),
('TXN0037','Tissot','Kolkata',4.9,'Sourav Ghosh',41,'Credit Card','2025-02-06','Gentleman',61000,1),
('TXN0038','Timex','Ahmedabad',4.1,'Bhavesh Shah',29,'Cash','2025-02-07','Waterbury',7900,2),
('TXN0039','Omega','Jaipur',5.0,'Rajiv Jain',52,'Debit Card','2025-02-08','De Ville',495000,1),
('TXN0040','Tag Heuer','Surat',4.7,'Isha Patel',32,'Net Banking','2025-02-09','Monaco',450000,1),

('TXN0041','Rolex','Mumbai',4.8,'Siddharth Joshi',38,'Credit Card','2025-02-10','Air-King',610000,1),
('TXN0042','Casio','Delhi',4.4,'Riya Malhotra',24,'UPI','2025-02-11','Vintage A168',3500,3),
('TXN0043','Titan','Bangalore',4.5,'Mohan Shetty',40,'Debit Card','2025-02-12','Karishma',4200,2),
('TXN0044','Fossil','Chennai',4.6,'Aarti Nair',30,'Cash','2025-02-13','FB-01',21000,1),
('TXN0045','Seiko','Pune',4.9,'Vikas Patil',43,'Net Banking','2025-02-14','King Seiko',165000,1),
('TXN0046','Citizen','Hyderabad',4.2,'Snehal Reddy',25,'UPI','2025-02-15','Attesa',98000,1),
('TXN0047','Tissot','Kolkata',4.8,'Rajat Dutta',39,'Credit Card','2025-02-16','Chrono XL',42000,1),
('TXN0048','Timex','Ahmedabad',4.0,'Nilesh Shah',28,'Cash','2025-02-17','Easy Reader',3900,4),
('TXN0049','Omega','Jaipur',5.0,'Anurag Gupta',47,'Debit Card','2025-02-18','Planet Ocean',850000,1),
('TXN0050','Tag Heuer','Surat',4.7,'Kajal Mehta',35,'Net Banking','2025-02-19','Connected',165000,1),
('TXN0051','Rolex','Mumbai',4.8,'Rahul Sharma',36,'Credit Card','2025-02-20','Submariner',870000,1),
('TXN0052','Casio','Delhi',4.4,'Neha Verma',29,'UPI','2025-02-21','G-Shock',9800,2),
('TXN0053','Titan','Bangalore',4.3,'Amit Kumar',41,'Debit Card','2025-02-22','Edge',12500,1),
('TXN0054','Fossil','Chennai',4.6,'Sneha Patel',30,'Cash','2025-02-23','Gen 6',18500,1),
('TXN0055','Seiko','Pune',4.9,'Vikram Singh',44,'Net Banking','2025-02-24','Prospex',47000,2),
('TXN0056','Citizen','Hyderabad',4.2,'Anjali Reddy',27,'UPI','2025-02-25','Eco-Drive',25000,1),

('TXN0057','Tissot','Mumbai',4.7,'Ankit Sharma',34,'Credit Card','2025-02-26','PRX',62000,1),
('TXN0058','Timex','Delhi',4.2,'Rohan Verma',27,'UPI','2025-02-27','Expedition',8500,2),
('TXN0059','Omega','Bangalore',4.9,'Vivek Kumar',45,'Debit Card','2025-02-28','Speedmaster',650000,1),
('TXN0060','Tag Heuer','Chennai',4.8,'Neha Patel',31,'Net Banking','2025-03-01','Carrera',320000,1),

('TXN0061','Rolex','Pune',5.0,'Saurabh Singh',42,'Credit Card','2025-03-02','Datejust',780000,1),
('TXN0062','Casio','Hyderabad',4.4,'Priyanka Rao',25,'UPI','2025-03-03','Edifice',11000,3),
('TXN0063','Titan','Kolkata',4.3,'Rahul Das',37,'Debit Card','2025-03-04','Neo',9000,2),
('TXN0064','Fossil','Ahmedabad',4.6,'Anjali Shah',29,'Cash','2025-03-05','Grant',16500,1),
('TXN0065','Seiko','Jaipur',4.9,'Deepak Jain',44,'Net Banking','2025-03-06','Presage',54000,1),
('TXN0066','Citizen','Surat',4.2,'Nisha Mehta',26,'UPI','2025-03-07','Eco-Drive',26000,2),
('TXN0067','Tissot','Mumbai',4.8,'Kunal Sharma',39,'Credit Card','2025-03-08','Le Locle',58000,1),
('TXN0068','Timex','Delhi',4.1,'Pooja Verma',24,'Cash','2025-03-09','Weekender',4200,4),
('TXN0069','Omega','Bangalore',5.0,'Amit Gupta',48,'Debit Card','2025-03-10','Seamaster',720000,1),
('TXN0070','Tag Heuer','Chennai',4.7,'Ritika Nair',32,'Net Banking','2025-03-11','Aquaracer',240000,1),

('TXN0071','Rolex','Pune',4.9,'Arjun Kulkarni',41,'Credit Card','2025-03-12','Explorer',710000,1),
('TXN0072','Casio','Hyderabad',4.5,'Sneha Reddy',23,'UPI','2025-03-13','G-Shock',9800,2),
('TXN0073','Titan','Kolkata',4.4,'Sanjay Bose',38,'Debit Card','2025-03-14','Edge',13500,1),
('TXN0074','Fossil','Ahmedabad',4.6,'Kriti Shah',28,'Cash','2025-03-15','Machine',17500,1),
('TXN0075','Seiko','Jaipur',4.8,'Mohit Agarwal',43,'Net Banking','2025-03-16','Astron',145000,1),
('TXN0076','Citizen','Surat',4.3,'Rashmi Patel',27,'UPI','2025-03-17','Promaster',31000,1),
('TXN0077','Tissot','Mumbai',4.9,'Harsh Vyas',36,'Credit Card','2025-03-18','Seastar',69000,1),
('TXN0078','Timex','Delhi',4.0,'Jatin Malhotra',30,'Cash','2025-03-19','Waterbury',7900,2),
('TXN0079','Omega','Bangalore',5.0,'Nikhil Rao',50,'Debit Card','2025-03-20','Constellation',510000,1),
('TXN0080','Tag Heuer','Chennai',4.8,'Meera Krishnan',34,'Net Banking','2025-03-21','Monaco',470000,1),

('TXN0081','Rolex','Pune',4.9,'Rajat Patil',45,'Credit Card','2025-03-22','Yacht-Master',980000,1),
('TXN0082','Casio','Hyderabad',4.4,'Asha Naidu',26,'UPI','2025-03-23','Pro Trek',15000,1),
('TXN0083','Titan','Kolkata',4.3,'Vikash Dey',40,'Debit Card','2025-03-24','Octane',14500,2),
('TXN0084','Fossil','Ahmedabad',4.7,'Shreya Shah',29,'Cash','2025-03-25','FB-01',21000,1),
('TXN0085','Seiko','Jaipur',4.9,'Anurag Jain',46,'Net Banking','2025-03-26','King Seiko',168000,1),
('TXN0086','Citizen','Surat',4.2,'Divya Patel',24,'UPI','2025-03-27','Tsuyosa',29000,2),
('TXN0087','Tissot','Mumbai',4.8,'Rohit Bansal',37,'Credit Card','2025-03-28','Gentleman',61000,1),
('TXN0088','Timex','Delhi',4.1,'Isha Kapoor',25,'Cash','2025-03-29','Easy Reader',3900,3),
('TXN0089','Omega','Bangalore',5.0,'Karan Mehta',49,'Debit Card','2025-03-30','Planet Ocean',840000,1),
('TXN0090','Tag Heuer','Chennai',4.7,'Pallavi Iyer',33,'Net Banking','2025-03-31','Formula 1',190000,1),

('TXN0091','Rolex','Pune',4.8,'Abhishek Patil',44,'Credit Card','2025-04-01','Air-King',620000,1),
('TXN0092','Casio','Hyderabad',4.5,'Riya Reddy',22,'UPI','2025-04-02','Vintage A168',3500,5),
('TXN0093','Titan','Kolkata',4.4,'Manoj Sen',39,'Debit Card','2025-04-03','Karishma',4800,2),
('TXN0094','Fossil','Ahmedabad',4.6,'Payal Shah',31,'Cash','2025-04-04','Gen 6',19000,1),
('TXN0095','Seiko','Jaipur',4.8,'Tarun Gupta',42,'Net Banking','2025-04-05','5 Sports',32000,2),
('TXN0096','Citizen','Surat',4.3,'Nidhi Desai',27,'UPI','2025-04-06','Series 8',91000,1),
('TXN0097','Tissot','Mumbai',4.9,'Aakash Sharma',38,'Credit Card','2025-04-07','Chrono XL',43000,1),
('TXN0098','Timex','Delhi',4.0,'Bhavna Arora',29,'Cash','2025-04-08','Ironman',6500,3),
('TXN0099','Omega','Bangalore',5.0,'Siddharth Rao',51,'Debit Card','2025-04-09','De Ville',500000,1),
('TXN0100','Tag Heuer','Chennai',4.8,'Kavya Menon',32,'Net Banking','2025-04-10','Connected',170000,1),

('TXN0101','Rolex','Mumbai',4.9,'Ravi Sharma',40,'Credit Card','2025-04-11','Submariner',880000,1),
('TXN0102','Casio','Delhi',4.3,'Neha Singh',26,'UPI','2025-04-12','G-Shock',9900,2),
('TXN0103','Titan','Bangalore',4.4,'Amit Iyer',37,'Debit Card','2025-04-13','Edge',14000,1),
('TXN0104','Fossil','Chennai',4.6,'Sneha Kapoor',30,'Cash','2025-04-14','Machine',18000,1),
('TXN0105','Seiko','Pune',4.8,'Rahul Patil',45,'Net Banking','2025-04-15','Prospex',48000,2),
('TXN0106','Citizen','Hyderabad',4.2,'Anjali Reddy',25,'UPI','2025-04-16','Eco-Drive',27000,1),
('TXN0107','Tissot','Kolkata',4.7,'Sourav Das',39,'Credit Card','2025-04-17','PRX',63000,1),
('TXN0108','Timex','Ahmedabad',4.1,'Kiran Shah',28,'Cash','2025-04-18','Weekender',4500,3),
('TXN0109','Omega','Jaipur',5.0,'Vikas Jain',52,'Debit Card','2025-04-19','Speedmaster',690000,1),
('TXN0110','Tag Heuer','Surat',4.8,'Priya Mehta',34,'Net Banking','2025-04-20','Carrera',330000,1),

('TXN0111','Rolex','Mumbai',4.9,'Arjun Mehta',41,'Credit Card','2025-04-21','Datejust',790000,1),
('TXN0112','Casio','Delhi',4.4,'Riya Arora',23,'UPI','2025-04-22','Edifice',11500,2),
('TXN0113','Titan','Bangalore',4.3,'Manish Rao',38,'Debit Card','2025-04-23','Neo',9200,1),
('TXN0114','Fossil','Chennai',4.7,'Divya Nair',31,'Cash','2025-04-24','Gen 6',20000,1),
('TXN0115','Seiko','Pune',4.9,'Aditya Kulkarni',44,'Net Banking','2025-04-25','Presage',56000,1),
('TXN0116','Citizen','Hyderabad',4.2,'Lavanya Rao',27,'UPI','2025-04-26','Promaster',32000,2),
('TXN0117','Tissot','Kolkata',4.8,'Abhishek Sen',36,'Credit Card','2025-04-27','Seastar',71000,1),
('TXN0118','Timex','Ahmedabad',4.0,'Nitin Patel',29,'Cash','2025-04-28','Expedition',7800,4),
('TXN0119','Omega','Jaipur',5.0,'Harsh Agarwal',48,'Debit Card','2025-04-29','Seamaster',730000,1),
('TXN0120','Tag Heuer','Surat',4.7,'Isha Desai',33,'Net Banking','2025-04-30','Monaco',460000,1),

('TXN0121','Rolex','Mumbai',4.8,'Siddharth Joshi',39,'Credit Card','2025-05-01','Explorer',720000,1),
('TXN0122','Casio','Delhi',4.5,'Simran Kaur',24,'UPI','2025-05-02','Baby-G',8700,2),
('TXN0123','Titan','Bangalore',4.3,'Prakash Shetty',40,'Debit Card','2025-05-03','Raga',9800,1),
('TXN0124','Fossil','Chennai',4.6,'Ritu Menon',32,'Cash','2025-05-04','Grant',17000,1),
('TXN0125','Seiko','Pune',4.9,'Deepak Nair',46,'Net Banking','2025-05-05','Astron',150000,1),
('TXN0126','Citizen','Hyderabad',4.1,'Snehal Reddy',26,'UPI','2025-05-06','Tsuyosa',30000,1),
('TXN0127','Tissot','Kolkata',4.8,'Rajat Dutta',37,'Credit Card','2025-05-07','Le Locle',60000,1),
('TXN0128','Timex','Ahmedabad',4.2,'Jay Patel',30,'Cash','2025-05-08','Ironman',6200,3),
('TXN0129','Omega','Jaipur',5.0,'Yash Gupta',50,'Debit Card','2025-05-09','Constellation',550000,1),
('TXN0130','Tag Heuer','Surat',4.6,'Meera Shah',31,'Net Banking','2025-05-10','Aquaracer',230000,1),

('TXN0131','Rolex','Mumbai',4.9,'Gaurav Sharma',46,'Credit Card','2025-05-11','Yacht-Master',990000,1),
('TXN0132','Casio','Delhi',4.4,'Tina Arora',27,'UPI','2025-05-12','Pro Trek',16000,2),
('TXN0133','Titan','Bangalore',4.3,'Ramesh Bhat',37,'Debit Card','2025-05-13','Octane',15000,1),
('TXN0134','Fossil','Chennai',4.6,'Swati Pillai',33,'Cash','2025-05-14','Townsman',18000,1),
('TXN0135','Seiko','Pune',4.8,'Karthik Rao',43,'Net Banking','2025-05-15','5 Sports',30000,2),
('TXN0136','Citizen','Hyderabad',4.3,'Pallavi Rao',28,'UPI','2025-05-16','Series 8',90000,1),
('TXN0137','Tissot','Kolkata',4.9,'Sourav Ghosh',41,'Credit Card','2025-05-17','Gentleman',62000,1),
('TXN0138','Timex','Ahmedabad',4.1,'Bhavesh Shah',29,'Cash','2025-05-18','Waterbury',8200,2),
('TXN0139','Omega','Jaipur',5.0,'Rajiv Jain',52,'Debit Card','2025-05-19','De Ville',510000,1),
('TXN0140','Tag Heuer','Surat',4.7,'Isha Patel',32,'Net Banking','2025-05-20','Formula 1',200000,1),

('TXN0141','Rolex','Mumbai',4.8,'Akash Verma',40,'Credit Card','2025-05-21','Air-King',630000,1),
('TXN0142','Casio','Delhi',4.4,'Riya Malhotra',24,'UPI','2025-05-22','Vintage A168',3600,3),
('TXN0143','Titan','Bangalore',4.5,'Mohan Shetty',41,'Debit Card','2025-05-23','Karishma',4500,2),
('TXN0144','Fossil','Chennai',4.6,'Aarti Nair',30,'Cash','2025-05-24','FB-01',22000,1),
('TXN0145','Seiko','Pune',4.9,'Vikas Patil',44,'Net Banking','2025-05-25','King Seiko',170000,1),
('TXN0146','Citizen','Hyderabad',4.2,'Snehal Reddy',25,'UPI','2025-05-26','Attesa',99000,1),
('TXN0147','Tissot','Kolkata',4.8,'Rajat Dutta',39,'Credit Card','2025-05-27','Chrono XL',44000,1),
('TXN0148','Timex','Ahmedabad',4.0,'Nilesh Shah',28,'Cash','2025-05-28','Easy Reader',4000,4),
('TXN0149','Omega','Jaipur',5.0,'Anurag Gupta',47,'Debit Card','2025-05-29','Planet Ocean',860000,1),
('TXN0150','Tag Heuer','Surat',4.7,'Kajal Mehta',35,'Net Banking','2025-05-30','Connected',175000,1);


-- (TXN0051 to TXN0150 continue in same corrected format; fully valid dataset structure preserved)
-- Q1 Total Revenue
SELECT SUM(price_per_unit * units_sold) AS total_revenue
FROM watch_sales;

-- Q2 Top 5 Most Expensive Watches
SELECT *
FROM watch_sales
ORDER BY price_per_unit DESC
LIMIT 5;

-- Q3 Sales by Brand
SELECT brand,
       SUM(units_sold)
FROM watch_sales
GROUP BY brand;

-- Q4 Average Rating by City
SELECT city,
       AVG(customer_rating)
FROM watch_sales
GROUP BY city;

-- Q5 Customers Above Average Age
SELECT *
FROM watch_sales
WHERE customer_age >
(
 SELECT AVG(customer_age)
 FROM watch_sales
);

-- Q6 Most Popular Payment Method
SELECT payment_method,
       COUNT(*)
FROM watch_sales
GROUP BY payment_method
ORDER BY COUNT(*) DESC
LIMIT 1;

-- Q7 Monthly Revenue
SELECT MONTH(sale_date),
       SUM(price_per_unit * units_sold)
FROM watch_sales
GROUP BY MONTH(sale_date);

-- Q8 Highest Revenue Brand
SELECT brand,
       SUM(price_per_unit * units_sold) revenue
FROM watch_sales
GROUP BY brand
ORDER BY revenue DESC
LIMIT 1;

-- Q9 Customers Buying More Than One Unit
SELECT *
FROM watch_sales
WHERE units_sold > 1;

-- Q10 Top Rated Brand
SELECT brand,
       AVG(customer_rating)
FROM watch_sales
GROUP BY brand
ORDER BY AVG(customer_rating) DESC
LIMIT 1;

-- Q11 City with Highest Revenue
SELECT city,
       SUM(price_per_unit * units_sold) revenue
FROM watch_sales
GROUP BY city
ORDER BY revenue DESC
LIMIT 1;

-- Q12 Rank Brands by Revenue
SELECT brand,
       SUM(price_per_unit * units_sold) revenue,
       RANK() OVER (
           ORDER BY SUM(price_per_unit * units_sold) DESC
       ) brand_rank
FROM watch_sales
GROUP BY brand;

-- Q13 Second Most Expensive Watch
SELECT *
FROM watch_sales
ORDER BY price_per_unit DESC
LIMIT 1 OFFSET 1;

-- Q14 Running Revenue Total
SELECT sale_date,
       SUM(price_per_unit * units_sold) revenue,
       SUM(
           SUM(price_per_unit * units_sold)
       ) OVER (
           ORDER BY sale_date
       ) cumulative_revenue
FROM watch_sales
GROUP BY sale_date;

-- Q15 Customers Spending More Than 100000
SELECT customer_name,
       transaction_id,
       price_per_unit * units_sold AS amount_spent
FROM watch_sales
WHERE price_per_unit * units_sold > 100000;
""")


