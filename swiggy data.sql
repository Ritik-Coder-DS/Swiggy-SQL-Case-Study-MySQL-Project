-- =========================================
-- CREATE DATABASE
-- =========================================
drop database if exists swiggy_case_study;
CREATE DATABASE swiggy_case_study;
USE swiggy_case_study;

-- =========================================
-- 1. CUSTOMERS TABLE
-- =========================================

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    email VARCHAR(100),
    phone VARCHAR(15),
    city VARCHAR(50),
    signup_date DATE
);

INSERT INTO customers VALUES
(1,'Rohit Sharma','rohit@gmail.com','9876543210','Mumbai','2024-01-10'),
(2,'Priya Singh','priya@gmail.com','9876543211','Delhi','2024-02-12'),
(3,'Aman Verma','aman@gmail.com','9876543212','Pune','2024-03-15'),
(4,'Sneha Patel','sneha@gmail.com','9876543213','Ahmedabad','2024-04-18'),
(5,'Karan Mehta','karan@gmail.com','9876543214','Bangalore','2024-05-20'),
(6,'Anjali Gupta','anjali@gmail.com','9876543215','Hyderabad','2024-06-25'),
(7,'Vikas Kumar','vikas@gmail.com','9876543216','Chennai','2024-07-10'),
(8,'Neha Jain','neha@gmail.com','9876543217','Kolkata','2024-08-14'),
(9,'Rahul Das','rahul@gmail.com','9876543218','Jaipur','2024-09-16'),
(10,'Pooja Rai','pooja@gmail.com','9876543219','Lucknow','2024-10-21'),
(11,'Rohit Sharma','rohit@gmail.com','9876543220','Mumbai','2024-11-01'),
(12,'Simran Kaur',NULL,'9876543221','Delhi','2024-11-05'),
(13,'Aman Verma','aman2@gmail.com',NULL,'Pune','2024-11-10'),
(14,'Neha Jain','neha@gmail.com','9876543223','Kolkata','2024-11-12'),
(15,NULL,'test@gmail.com','9876543224','Chennai','2024-11-15');

-- =========================================
-- 2. RESTAURANTS TABLE
-- =========================================

CREATE TABLE restaurants (
    restaurant_id INT PRIMARY KEY,
    restaurant_name VARCHAR(100),
    cuisine VARCHAR(50),
    city VARCHAR(50),
    rating DECIMAL(2,1)
);

INSERT INTO restaurants VALUES
(101,'Burger Hub','Fast Food','Mumbai',4.2),
(102,'Pizza Palace','Italian','Delhi',4.5),
(103,'Biryani House','Mughlai','Hyderabad',4.7),
(104,'South Spice','South Indian','Chennai',4.3),
(105,'Chinese Wok','Chinese','Bangalore',4.1),
(106,'Punjabi Tadka','North Indian','Pune',4.4),
(107,'Tandoori Flames','BBQ','Delhi',4.6),
(108,'Roll Express','Street Food','Kolkata',4.0),
(109,'Healthy Bowl','Healthy Food','Mumbai',4.5),
(110,'Cafe Coffee','Cafe','Ahmedabad',4.2),
(111,'Burger Hub','Fast Food','Mumbai',4.2),
(112,'Spicy Treat',NULL,'Delhi',4.0),
(113,'Pizza Palace','Italian','Delhi',4.5),
(114,'Food Corner','Chinese','Pune',NULL),
(115,NULL,'Cafe','Mumbai',3.9);

-- =========================================
-- 3. MENU_ITEMS TABLE
-- =========================================

CREATE TABLE menu_items (
    item_id INT PRIMARY KEY,
    restaurant_id INT,
    item_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2),
    FOREIGN KEY (restaurant_id) REFERENCES restaurants(restaurant_id)
);

INSERT INTO menu_items VALUES
(1,101,'Cheese Burger','Burger',150),
(2,101,'Veg Burger','Burger',120),
(3,102,'Farmhouse Pizza','Pizza',350),
(4,102,'Margherita Pizza','Pizza',250),
(5,103,'Chicken Biryani','Biryani',300),
(6,103,'Mutton Biryani','Biryani',450),
(7,104,'Masala Dosa','South Indian',100),
(8,104,'Idli Sambar','South Indian',80),
(9,105,'Hakka Noodles','Chinese',180),
(10,106,'Butter Chicken','North Indian',320),
(11,101,'Cheese Burger','Burger',150),
(12,102,NULL,'Pizza',280),
(13,103,'Chicken Biryani','Biryani',300),
(14,104,'Plain Dosa',NULL,90),
(15,105,'Fried Rice','Chinese',NULL);

-- =========================================
-- 4. DELIVERY_PARTNERS TABLE
-- =========================================

CREATE TABLE delivery_partners (
    partner_id INT PRIMARY KEY,
    partner_name VARCHAR(100),
    phone VARCHAR(15),
    vehicle_type VARCHAR(30),
    city VARCHAR(50)
);

INSERT INTO delivery_partners VALUES
(1,'Ramesh','9991110001','Bike','Mumbai'),
(2,'Suresh','9991110002','Scooter','Delhi'),
(3,'Mahesh','9991110003','Bike','Pune'),
(4,'Ganesh','9991110004','Bike','Hyderabad'),
(5,'Dinesh','9991110005','Scooter','Bangalore'),
(6,'Mukesh','9991110006','Bike','Chennai'),
(7,'Rajesh','9991110007','Bike','Delhi'),
(8,'Naresh','9991110008','Scooter','Kolkata'),
(9,'Lokesh','9991110009','Bike','Ahmedabad'),
(10,'Yogesh','9991110010','Bike','Lucknow'),
(11,'Ramesh','9991110011','Bike','Mumbai'),
(12,'Sanjay',NULL,'Scooter','Delhi'),
(13,'Mahesh','9991110013',NULL,'Pune'),
(14,'Ganesh','9991110014','Bike','Hyderabad'),
(15,NULL,'9991110015','Bike','Bangalore');

-- =========================================
-- 5. COUPONS TABLE
-- =========================================

CREATE TABLE coupons (
    coupon_id INT PRIMARY KEY,
    coupon_code VARCHAR(50),
    discount_percent INT,
    expiry_date DATE
);

INSERT INTO coupons VALUES
(1,'SWIGGY50',50,'2026-12-31'),
(2,'FIRSTORDER',40,'2026-11-30'),
(3,'FREEDEL',20,'2026-10-31'),
(4,'SAVE100',25,'2026-09-30'),
(5,'MEGADEAL',35,'2026-08-31'),
(6,'SWIGGY50',50,'2026-12-31'),
(7,'NEWUSER',NULL,'2026-11-15'),
(8,NULL,20,'2026-10-20'),
(9,'SAVE50',15,NULL),
(10,'FREEDEL',20,'2026-10-31');

-- =========================================
-- 6. ORDERS TABLE
-- =========================================

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    restaurant_id INT,
    partner_id INT,
    coupon_id INT,
    order_date DATETIME,
    total_amount DECIMAL(10,2),
    order_status VARCHAR(50),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (restaurant_id) REFERENCES restaurants(restaurant_id),
    FOREIGN KEY (partner_id) REFERENCES delivery_partners(partner_id),
    FOREIGN KEY (coupon_id) REFERENCES coupons(coupon_id)
);

INSERT INTO orders VALUES
(1001,1,101,1,1,'2026-05-01 12:30:00',300,'Delivered'),
(1002,2,102,2,2,'2026-05-02 01:00:00',500,'Delivered'),
(1003,3,103,4,3,'2026-05-03 02:15:00',450,'Cancelled'),
(1004,4,104,6,NULL,'2026-05-04 09:20:00',180,'Delivered'),
(1005,5,105,5,4,'2026-05-05 08:45:00',350,'Pending'),
(1006,6,106,3,NULL,'2026-05-06 07:30:00',600,'Delivered'),
(1007,7,107,7,5,'2026-05-07 10:10:00',700,'Delivered'),
(1008,8,108,8,NULL,'2026-05-08 11:25:00',220,'Cancelled'),
(1009,9,109,9,1,'2026-05-09 01:40:00',410,'Delivered'),
(1010,10,110,10,NULL,'2026-05-10 06:50:00',290,'Pending'),
(1011,1,101,1,1,'2026-05-11 10:00:00',300,'Delivered'),
(1012,2,102,2,NULL,'2026-05-12 11:00:00',NULL,'Pending'),
(1013,3,103,NULL,3,'2026-05-13 12:00:00',450,'Cancelled'),
(1014,4,104,6,NULL,'2026-05-14 01:00:00',180,NULL),
(1015,5,105,5,4,'2026-05-15 02:00:00',350,'Pending');

-- =========================================
-- 7. ORDER_ITEMS TABLE
-- =========================================

CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY,
    order_id INT,
    item_id INT,
    quantity INT,
    subtotal DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (item_id) REFERENCES menu_items(item_id)
);

INSERT INTO order_items VALUES
(1,1001,1,2,300),
(2,1002,3,1,350),
(3,1002,4,1,250),
(4,1003,5,1,300),
(5,1004,7,1,100),
(6,1004,8,1,80),
(7,1005,9,2,360),
(8,1006,10,2,640),
(9,1007,5,2,600),
(10,1008,2,1,120),
(11,1011,1,2,300),
(12,1012,3,NULL,350),
(13,1013,5,1,NULL),
(14,1014,NULL,1,100),
(15,1015,9,2,360);

-- =========================================
-- 8. PAYMENTS TABLE
-- =========================================

CREATE TABLE payments (
    payment_id INT PRIMARY KEY,
    order_id INT,
    payment_method VARCHAR(50),
    payment_status VARCHAR(50),
    payment_date DATETIME,
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

INSERT INTO payments VALUES
(1,1001,'UPI','Success','2026-05-01 12:35:00'),
(2,1002,'Credit Card','Success','2026-05-02 01:05:00'),
(3,1003,'Cash','Failed','2026-05-03 02:20:00'),
(4,1004,'UPI','Success','2026-05-04 09:25:00'),
(5,1005,'Debit Card','Pending','2026-05-05 08:50:00'),
(6,1006,'Net Banking','Success','2026-05-06 07:35:00'),
(7,1007,'UPI','Success','2026-05-07 10:15:00'),
(8,1008,'Cash','Failed','2026-05-08 11:30:00'),
(9,1009,'Credit Card','Success','2026-05-09 01:45:00'),
(10,1010,'UPI','Pending','2026-05-10 06:55:00'),
(11,1011,'UPI','Success','2026-05-11 10:05:00'),
(12,1012,NULL,'Pending','2026-05-12 11:05:00'),
(13,1013,'Cash',NULL,'2026-05-13 12:05:00'),
(14,1014,'Debit Card','Success',NULL),
(15,1015,'UPI','Pending','2026-05-15 02:05:00');

-- =========================================
-- 9. RESTAURANT_REVIEWS TABLE
-- =========================================

CREATE TABLE restaurant_reviews (
    review_id INT PRIMARY KEY,
    customer_id INT,
    restaurant_id INT,
    rating INT,
    review_text VARCHAR(255),
    review_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (restaurant_id) REFERENCES restaurants(restaurant_id)
);

INSERT INTO restaurant_reviews VALUES
(1,1,101,5,'Amazing burgers','2026-05-02'),
(2,2,102,4,'Pizza was tasty','2026-05-03'),
(3,3,103,5,'Best biryani','2026-05-04'),
(4,4,104,4,'Good dosa','2026-05-05'),
(5,5,105,3,'Noodles were average','2026-05-06'),
(6,6,106,5,'Excellent food','2026-05-07'),
(7,7,107,5,'Loved BBQ','2026-05-08'),
(8,8,108,3,'Okay rolls','2026-05-09'),
(9,9,109,4,'Healthy and fresh','2026-05-10'),
(10,10,110,4,'Nice coffee','2026-05-11'),
(11,1,101,5,'Amazing burgers','2026-05-12'),
(12,2,102,NULL,'Good pizza','2026-05-13'),
(13,3,103,5,NULL,'2026-05-14'),
(14,4,104,4,'Nice food',NULL),
(15,5,105,3,'Average noodles','2026-05-15');

-- =========================================
-- 10. ORDER_TRACKING TABLE
-- =========================================

CREATE TABLE order_tracking (
    tracking_id INT PRIMARY KEY,
    order_id INT,
    status VARCHAR(50),
    tracking_time DATETIME,
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

INSERT INTO order_tracking VALUES
(1,1001,'Order Placed','2026-05-01 12:30:00'),
(2,1001,'Preparing','2026-05-01 12:40:00'),
(3,1001,'Out for Delivery','2026-05-01 01:00:00'),
(4,1001,'Delivered','2026-05-01 01:20:00'),
(5,1002,'Order Placed','2026-05-02 01:00:00'),
(6,1002,'Preparing','2026-05-02 01:15:00'),
(7,1003,'Cancelled','2026-05-03 02:30:00'),
(8,1004,'Delivered','2026-05-04 09:50:00'),
(9,1005,'Preparing','2026-05-05 09:00:00'),
(10,1006,'Delivered','2026-05-06 08:10:00'),
(11,1011,'Order Placed','2026-05-11 10:00:00'),
(12,1012,NULL,'2026-05-12 11:10:00'),
(13,1013,'Cancelled',NULL),
(14,1014,'Preparing','2026-05-14 01:20:00'),
(15,1015,'Preparing','2026-05-15 02:20:00');

-- =========================================
-- CHECK DATA
-- =========================================

SELECT * FROM customers;
SELECT * FROM restaurants;
SELECT * FROM menu_items;
SELECT * FROM delivery_partners;
SELECT * FROM coupons;
SELECT * FROM orders;
SELECT * FROM order_items;
SELECT * FROM payments;
SELECT * FROM restaurant_reviews;
SELECT * FROM order_tracking;