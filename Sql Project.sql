CREATE DATABASE retail_store_db;

USE retail_store_db;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100) NOT NULL,
    city VARCHAR(50) NOT NULL,
    phone VARCHAR(15) UNIQUE,
    registration_date DATE NOT NULL
);

CREATE TABLE products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    stock INT NOT NULL
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    product_id INT,
    quantity INT NOT NULL,
    payment_method VARCHAR(20),
    order_status VARCHAR(20),
    order_date DATE NOT NULL,

    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id),

    FOREIGN KEY (product_id)
        REFERENCES products(product_id)
);

SHOW TABLES;

DESC customers;

DESC products;

DESC orders;

ALTER TABLE customers
ADD COLUMN gender VARCHAR(10) NOT NULL AFTER customer_name;

ALTER TABLE customers
ADD COLUMN email VARCHAR(100) UNIQUE AFTER phone;

DESC customers;

INSERT INTO customers
(customer_name, gender, city, phone, email, registration_date)
VALUES
('Aarav Sharma','Male','Pune','9876500001','aarav.sharma@gmail.com','2024-01-15'),
('Priya Patil','Female','Mumbai','9876500002','priya.patil@gmail.com','2024-01-20'),
('Rahul Deshmukh','Male','Nashik','9876500003','rahul.deshmukh@gmail.com','2024-02-01'),
('Sneha Joshi','Female','Nagpur','9876500004','sneha.joshi@gmail.com','2024-02-10'),
('Rohan Kulkarni','Male','Ahmednagar','9876500005','rohan.kulkarni@gmail.com','2024-02-18'),
('Anjali More','Female','Kolhapur','9876500006','anjali.more@gmail.com','2024-03-02'),
('Vikas Shinde','Male','Satara','9876500007','vikas.shinde@gmail.com','2024-03-15'),
('Neha Pawar','Female','Solapur','9876500008','neha.pawar@gmail.com','2024-03-25'),
('Karan Chavan','Male','Aurangabad','9876500009','karan.chavan@gmail.com','2024-04-05'),
('Pooja Jadhav','Female','Thane','9876500010','pooja.jadhav@gmail.com','2024-04-18');

INSERT INTO customers
(customer_name, gender, city, phone, email, registration_date)
VALUES
('Aditya Bhosale','Male','Pune','9876500011','aditya.bhosale@gmail.com','2024-04-20'),
('Kavita Patil','Female','Mumbai','9876500012','kavita.patil@gmail.com','2024-04-22'),
('Sagar Shinde','Male','Nashik','9876500013','sagar.shinde@gmail.com','2024-04-25'),
('Meera Kulkarni','Female','Ahmednagar','9876500014','meera.kulkarni@gmail.com','2024-05-01'),
('Omkar Jadhav','Male','Kolhapur','9876500015','omkar.jadhav@gmail.com','2024-05-03'),
('Rutuja More','Female','Nagpur','9876500016','rutuja.more@gmail.com','2024-05-05'),
('Nikhil Chavan','Male','Solapur','9876500017','nikhil.chavan@gmail.com','2024-05-08'),
('Aishwarya Pawar','Female','Satara','9876500018','aishwarya.pawar@gmail.com','2024-05-10'),
('Harshal Deshmukh','Male','Aurangabad','9876500019','harshal.deshmukh@gmail.com','2024-05-12'),
('Vaishnavi Joshi','Female','Thane','9876500020','vaishnavi.joshi@gmail.com','2024-05-15');

INSERT INTO customers
(customer_name, gender, city, phone, email, registration_date)
VALUES
('Akash Gaikwad','Male','Pune','9876500021','akash.gaikwad@gmail.com','2024-05-18'),
('Shruti Patwardhan','Female','Mumbai','9876500022','shruti.patwardhan@gmail.com','2024-05-20'),
('Tejas Shinde','Male','Nashik','9876500023','tejas.shinde@gmail.com','2024-05-22'),
('Sakshi Deshpande','Female','Nagpur','9876500024','sakshi.deshpande@gmail.com','2024-05-24'),
('Yash Patil','Male','Ahmednagar','9876500025','yash.patil@gmail.com','2024-05-26'),
('Riya Kulkarni','Female','Kolhapur','9876500026','riya.kulkarni@gmail.com','2024-05-28'),
('Abhishek More','Male','Solapur','9876500027','abhishek.more@gmail.com','2024-06-01'),
('Pallavi Chavan','Female','Satara','9876500028','pallavi.chavan@gmail.com','2024-06-03'),
('Rohit Pawar','Male','Aurangabad','9876500029','rohit.pawar@gmail.com','2024-06-05'),
('Isha Jadhav','Female','Thane','9876500030','isha.jadhav@gmail.com','2024-06-08');

INSERT INTO customers
(customer_name, gender, city, phone, email, registration_date)
VALUES
('Siddharth Joshi','Male','Pune','9876500031','siddharth.joshi@gmail.com','2024-06-10'),
('Komal Bhosale','Female','Mumbai','9876500032','komal.bhosale@gmail.com','2024-06-12'),
('Pratik Shinde','Male','Nashik','9876500033','pratik.shinde@gmail.com','2024-06-15'),
('Monika Patil','Female','Nagpur','9876500034','monika.patil@gmail.com','2024-06-17'),
('Nitin Chavan','Male','Ahmednagar','9876500035','nitin.chavan@gmail.com','2024-06-20'),
('Pallavi More','Female','Kolhapur','9876500036','pallavi.more@gmail.com','2024-06-22'),
('Amit Deshmukh','Male','Solapur','9876500037','amit.deshmukh@gmail.com','2024-06-25'),
('Poonam Pawar','Female','Satara','9876500038','poonam.pawar@gmail.com','2024-06-28'),
('Ganesh Kulkarni','Male','Aurangabad','9876500039','ganesh.kulkarni@gmail.com','2024-07-01'),
('Shweta Jadhav','Female','Thane','9876500040','shweta.jadhav@gmail.com','2024-07-03');

INSERT INTO customers
(customer_name, gender, city, phone, email, registration_date)
VALUES
('Kunal Patil','Male','Pune','9876500041','kunal.patil@gmail.com','2024-07-05'),
('Aarti Gaikwad','Female','Mumbai','9876500042','aarti.gaikwad@gmail.com','2024-07-07'),
('Saurabh More','Male','Nashik','9876500043','saurabh.more@gmail.com','2024-07-10'),
('Deepali Joshi','Female','Nagpur','9876500044','deepali.joshi@gmail.com','2024-07-12'),
('Swapnil Chavan','Male','Ahmednagar','9876500045','swapnil.chavan@gmail.com','2024-07-15'),
('Madhuri Pawar','Female','Kolhapur','9876500046','madhuri.pawar@gmail.com','2024-07-17'),
('Vivek Deshpande','Male','Solapur','9876500047','vivek.deshpande@gmail.com','2024-07-20'),
('Sonali Shinde','Female','Satara','9876500048','sonali.shinde@gmail.com','2024-07-22'),
('Akshay Kulkarni','Male','Aurangabad','9876500049','akshay.kulkarni@gmail.com','2024-07-25'),
('Prajakta Patil','Female','Thane','9876500050','prajakta.patil@gmail.com','2024-07-28');

INSERT INTO customers
(customer_name, gender, city, phone, email, registration_date)
VALUES
('Aditya Kulkarni','Male','Pune','9876500061','aditya.kulkarni@gmail.com','2024-08-25'),
('Tanvi More','Female','Mumbai','9876500062','tanvi.more@gmail.com','2024-08-28'),
('Shubham Shinde','Male','Nashik','9876500063','shubham.shinde@gmail.com','2024-09-01'),
('Vaishali Patil','Female','Nagpur','9876500064','vaishali.patil@gmail.com','2024-09-03'),
('Ruturaj Chavan','Male','Ahmednagar','9876500065','ruturaj.chavan@gmail.com','2024-09-05'),
('Ankita Pawar','Female','Kolhapur','9876500066','ankita.pawar@gmail.com','2024-09-08'),
('Pranav Deshmukh','Male','Solapur','9876500067','pranav.deshmukh@gmail.com','2024-09-10'),
('Shraddha Gaikwad','Female','Satara','9876500068','shraddha.gaikwad@gmail.com','2024-09-12'),
('Vishal Jadhav','Male','Aurangabad','9876500069','vishal.jadhav@gmail.com','2024-09-15'),
('Pallavi Bhosale','Female','Thane','9876500070','pallavi.bhosale@gmail.com','2024-09-18');

INSERT INTO customers
(customer_name, gender, city, phone, email, registration_date)
VALUES
('Rohan Patwardhan','Male','Pune','9876500071','rohan.patwardhan@gmail.com','2024-09-20'),
('Snehal Shinde','Female','Mumbai','9876500072','snehal.shinde@gmail.com','2024-09-22'),
('Akshay More','Male','Nashik','9876500073','akshay.more@gmail.com','2024-09-25'),
('Dipali Chavan','Female','Nagpur','9876500074','dipali.chavan@gmail.com','2024-09-27'),
('Sagar Kulkarni','Male','Ahmednagar','9876500075','sagar.kulkarni@gmail.com','2024-10-01'),
('Rutuja Patil','Female','Kolhapur','9876500076','rutuja.patil@gmail.com','2024-10-03'),
('Mahesh Pawar','Male','Solapur','9876500077','mahesh.pawar@gmail.com','2024-10-05'),
('Pooja Deshpande','Female','Satara','9876500078','pooja.deshpande@gmail.com','2024-10-08'),
('Nikhil Bhosale','Male','Aurangabad','9876500079','nikhil.bhosale@gmail.com','2024-10-10'),
('Kajal More','Female','Thane','9876500080','kajal.more@gmail.com','2024-10-12');

INSERT INTO customers
(customer_name, gender, city, phone, email, registration_date)
VALUES
('Rahul Gaikwad','Male','Pune','9876500081','rahul.gaikwad@gmail.com','2024-10-15'),
('Monali Patil','Female','Mumbai','9876500082','monali.patil@gmail.com','2024-10-17'),
('Yogesh Jadhav','Male','Nashik','9876500083','yogesh.jadhav@gmail.com','2024-10-20'),
('Priyanka Shinde','Female','Nagpur','9876500084','priyanka.shinde@gmail.com','2024-10-22'),
('Harshal More','Male','Ahmednagar','9876500085','harshal.more@gmail.com','2024-10-25'),
('Komal Pawar','Female','Kolhapur','9876500086','komal.pawar@gmail.com','2024-10-28'),
('Sachin Kulkarni','Male','Solapur','9876500087','sachin.kulkarni@gmail.com','2024-11-01'),
('Aishwarya Patwardhan','Female','Satara','9876500088','aishwarya.patwardhan@gmail.com','2024-11-03'),
('Amol Chavan','Male','Aurangabad','9876500089','amol.chavan@gmail.com','2024-11-05'),
('Sonam Deshmukh','Female','Thane','9876500090','sonam.deshmukh@gmail.com','2024-11-08');

INSERT INTO customers
(customer_name, gender, city, phone, email, registration_date)
VALUES
('Ketan Patil','Male','Pune','9876500091','ketan.patil@gmail.com','2024-11-10'),
('Rashika More','Female','Mumbai','9876500092','rashika.more@gmail.com','2024-11-12'),
('Abhijeet Shinde','Male','Nashik','9876500093','abhijeet.shinde@gmail.com','2024-11-15'),
('Mugdha Joshi','Female','Nagpur','9876500094','mugdha.joshi@gmail.com','2024-11-18'),
('Swapnil Bhosale','Male','Ahmednagar','9876500095','swapnil.bhosale@gmail.com','2024-11-20'),
('Vaidehi Patil','Female','Kolhapur','9876500096','vaidehi.patil@gmail.com','2024-11-22'),
('Rakesh Chavan','Male','Solapur','9876500097','rakesh.chavan@gmail.com','2024-11-25'),
('Snehal Deshpande','Female','Satara','9876500098','snehal.deshpande@gmail.com','2024-11-27'),
('Akhil Pawar','Male','Aurangabad','9876500099','akhil.pawar@gmail.com','2024-11-29'),
('Shreya Kulkarni','Female','Thane','9876500100','shreya.kulkarni@gmail.com','2024-12-01');

INSERT INTO customers
(customer_name, gender, city, phone, email, registration_date)
VALUES
('Rohit Patil','Male','Pune','9876500101','rohit.patil101@gmail.com','2024-12-03'),
('Sneha Kulkarni','Female','Mumbai','9876500102','sneha.kulkarni102@gmail.com','2024-12-05'),
('Ajay More','Male','Nashik','9876500103','ajay.more103@gmail.com','2024-12-07'),
('Pallavi Shinde','Female','Nagpur','9876500104','pallavi.shinde104@gmail.com','2024-12-10'),
('Saurabh Chavan','Male','Ahmednagar','9876500105','saurabh.chavan105@gmail.com','2024-12-12'),
('Aditi Pawar','Female','Kolhapur','9876500106','aditi.pawar106@gmail.com','2024-12-15'),
('Nitin Patwardhan','Male','Solapur','9876500107','nitin.patwardhan107@gmail.com','2024-12-18'),
('Shraddha Jadhav','Female','Satara','9876500108','shraddha.jadhav108@gmail.com','2024-12-20'),
('Vivek Deshmukh','Male','Aurangabad','9876500109','vivek.deshmukh109@gmail.com','2024-12-22'),
('Anuja Joshi','Female','Thane','9876500110','anuja.joshi110@gmail.com','2024-12-25');

INSERT INTO customers
(customer_name, gender, city, phone, email, registration_date)
VALUES
('Kiran Bhosale','Male','Pune','9876500111','kiran.bhosale111@gmail.com','2025-01-02'),
('Pooja More','Female','Mumbai','9876500112','pooja.more112@gmail.com','2025-01-05'),
('Shubham Patil','Male','Nashik','9876500113','shubham.patil113@gmail.com','2025-01-08'),
('Deepika Chavan','Female','Nagpur','9876500114','deepika.chavan114@gmail.com','2025-01-10'),
('Aniket Kulkarni','Male','Ahmednagar','9876500115','aniket.kulkarni115@gmail.com','2025-01-12'),
('Rutuja Shinde','Female','Kolhapur','9876500116','rutuja.shinde116@gmail.com','2025-01-15'),
('Harish Pawar','Male','Solapur','9876500117','harish.pawar117@gmail.com','2025-01-18'),
('Neha Patil','Female','Satara','9876500118','neha.patil118@gmail.com','2025-01-20'),
('Akash Deshpande','Male','Aurangabad','9876500119','akash.deshpande119@gmail.com','2025-01-22'),
('Monika More','Female','Thane','9876500120','monika.more120@gmail.com','2025-01-25');

INSERT INTO customers
(customer_name, gender, city, phone, email, registration_date)
VALUES
('Rahul Shinde','Male','Pune','9876500121','rahul.shinde121@gmail.com','2025-01-28'),
('Komal Chavan','Female','Mumbai','9876500122','komal.chavan122@gmail.com','2025-01-30'),
('Sanket Patil','Male','Nashik','9876500123','sanket.patil123@gmail.com','2025-02-02'),
('Vaishnavi Kulkarni','Female','Nagpur','9876500124','vaishnavi.kulkarni124@gmail.com','2025-02-05'),
('Abhishek Pawar','Male','Ahmednagar','9876500125','abhishek.pawar125@gmail.com','2025-02-08'),
('Sonali More','Female','Kolhapur','9876500126','sonali.more126@gmail.com','2025-02-10'),
('Prasad Jadhav','Male','Solapur','9876500127','prasad.jadhav127@gmail.com','2025-02-12'),
('Rashmi Patwardhan','Female','Satara','9876500128','rashmi.patwardhan128@gmail.com','2025-02-15'),
('Amar Deshmukh','Male','Aurangabad','9876500129','amar.deshmukh129@gmail.com','2025-02-18'),
('Ishita Joshi','Female','Thane','9876500130','ishita.joshi130@gmail.com','2025-02-20');

INSERT INTO customers
(customer_name, gender, city, phone, email, registration_date)
VALUES
('Nikhil Patil','Male','Pune','9876500131','nikhil.patil131@gmail.com','2025-02-22'),
('Anjali Kulkarni','Female','Mumbai','9876500132','anjali.kulkarni132@gmail.com','2025-02-25'),
('Tejas More','Male','Nashik','9876500133','tejas.more133@gmail.com','2025-02-28'),
('Poonam Shinde','Female','Nagpur','9876500134','poonam.shinde134@gmail.com','2025-03-02'),
('Rohit Chavan','Male','Ahmednagar','9876500135','rohit.chavan135@gmail.com','2025-03-05'),
('Aarti Pawar','Female','Kolhapur','9876500136','aarti.pawar136@gmail.com','2025-03-08'),
('Mahesh Jadhav','Male','Solapur','9876500137','mahesh.jadhav137@gmail.com','2025-03-10'),
('Dipali Patil','Female','Satara','9876500138','dipali.patil138@gmail.com','2025-03-12'),
('Ganesh More','Male','Aurangabad','9876500139','ganesh.more139@gmail.com','2025-03-15'),
('Snehal Chavan','Female','Thane','9876500140','snehal.chavan140@gmail.com','2025-03-18');

INSERT INTO customers
(customer_name, gender, city, phone, email, registration_date)
VALUES
('Omkar Patil','Male','Pune','9876500141','omkar.patil141@gmail.com','2025-03-20'),
('Madhuri Kulkarni','Female','Mumbai','9876500142','madhuri.kulkarni142@gmail.com','2025-03-22'),
('Aditya Shinde','Male','Nashik','9876500143','aditya.shinde143@gmail.com','2025-03-25'),
('Priyanka More','Female','Nagpur','9876500144','priyanka.more144@gmail.com','2025-03-28'),
('Vishal Chavan','Male','Ahmednagar','9876500145','vishal.chavan145@gmail.com','2025-03-30'),
('Bhagyashree Patil','Female','Kolhapur','9876500146','bhagyashree.patil146@gmail.com','2025-04-02'),
('Rakesh Kulkarni','Male','Solapur','9876500147','rakesh.kulkarni147@gmail.com','2025-04-05'),
('Sakshi Pawar','Female','Satara','9876500148','sakshi.pawar148@gmail.com','2025-04-08'),
('Harshal Jadhav','Male','Aurangabad','9876500149','harshal.jadhav149@gmail.com','2025-04-10'),
('Kavya Deshmukh','Female','Thane','9876500150','kavya.deshmukh150@gmail.com','2025-04-12');

INSERT INTO customers
(customer_name, gender, city, phone, email, registration_date)
VALUES
('Omkar Patil','Male','Pune','9876500141','omkar.patil141@gmail.com','2025-03-20'),
('Madhuri Kulkarni','Female','Mumbai','9876500142','madhuri.kulkarni142@gmail.com','2025-03-22'),
('Aditya Shinde','Male','Nashik','9876500143','aditya.shinde143@gmail.com','2025-03-25'),
('Priyanka More','Female','Nagpur','9876500144','priyanka.more144@gmail.com','2025-03-28'),
('Vishal Chavan','Male','Ahmednagar','9876500145','vishal.chavan145@gmail.com','2025-03-30'),
('Bhagyashree Patil','Female','Kolhapur','9876500146','bhagyashree.patil146@gmail.com','2025-04-02'),
('Rakesh Kulkarni','Male','Solapur','9876500147','rakesh.kulkarni147@gmail.com','2025-04-05'),
('Sakshi Pawar','Female','Satara','9876500148','sakshi.pawar148@gmail.com','2025-04-08'),
('Harshal Jadhav','Male','Aurangabad','9876500149','harshal.jadhav149@gmail.com','2025-04-10'),
('Kavya Deshmukh','Female','Thane','9876500150','kavya.deshmukh150@gmail.com','2025-04-12');

INSERT INTO customers
(customer_name, gender, city, phone, email, registration_date)
VALUES
('Amit Patil','Male','Pune','9876500151','amit.patil151@gmail.com','2025-04-15'),
('Riya Kulkarni','Female','Mumbai','9876500152','riya.kulkarni152@gmail.com','2025-04-17'),
('Siddhesh More','Male','Nashik','9876500153','siddhesh.more153@gmail.com','2025-04-20'),
('Vaishali Chavan','Female','Nagpur','9876500154','vaishali.chavan154@gmail.com','2025-04-22'),
('Nilesh Jadhav','Male','Ahmednagar','9876500155','nilesh.jadhav155@gmail.com','2025-04-25'),
('Pallavi Patil','Female','Kolhapur','9876500156','pallavi.patil156@gmail.com','2025-04-27'),
('Kunal Deshmukh','Male','Solapur','9876500157','kunal.deshmukh157@gmail.com','2025-04-30'),
('Aishwarya More','Female','Satara','9876500158','aishwarya.more158@gmail.com','2025-05-02'),
('Rohit Pawar','Male','Aurangabad','9876500159','rohit.pawar159@gmail.com','2025-05-05'),
('Neha Chavan','Female','Thane','9876500160','neha.chavan160@gmail.com','2025-05-08');

INSERT INTO customers
(customer_name, gender, city, phone, email, registration_date)
VALUES
('Aditya Patwardhan','Male','Pune','9876500161','aditya.patwardhan161@gmail.com','2025-05-10'),
('Shruti More','Female','Mumbai','9876500162','shruti.more162@gmail.com','2025-05-12'),
('Vikas Patil','Male','Nashik','9876500163','vikas.patil163@gmail.com','2025-05-15'),
('Prachi Kulkarni','Female','Nagpur','9876500164','prachi.kulkarni164@gmail.com','2025-05-18'),
('Ganesh Chavan','Male','Ahmednagar','9876500165','ganesh.chavan165@gmail.com','2025-05-20'),
('Komal Jadhav','Female','Kolhapur','9876500166','komal.jadhav166@gmail.com','2025-05-22'),
('Sagar Pawar','Male','Solapur','9876500167','sagar.pawar167@gmail.com','2025-05-25'),
('Dipali Deshmukh','Female','Satara','9876500168','dipali.deshmukh168@gmail.com','2025-05-28'),
('Abhishek Patil','Male','Aurangabad','9876500169','abhishek.patil169@gmail.com','2025-05-30'),
('Sneha More','Female','Thane','9876500170','sneha.more170@gmail.com','2025-06-02');

INSERT INTO customers
(customer_name, gender, city, phone, email, registration_date)
VALUES
('Omkar Kulkarni','Male','Pune','9876500171','omkar.kulkarni171@gmail.com','2025-06-05'),
('Madhura Patil','Female','Mumbai','9876500172','madhura.patil172@gmail.com','2025-06-08'),
('Harsh Chavan','Male','Nashik','9876500173','harsh.chavan173@gmail.com','2025-06-10'),
('Poonam More','Female','Nagpur','9876500174','poonam.more174@gmail.com','2025-06-12'),
('Akshay Jadhav','Male','Ahmednagar','9876500175','akshay.jadhav175@gmail.com','2025-06-15'),
('Shweta Pawar','Female','Kolhapur','9876500176','shweta.pawar176@gmail.com','2025-06-18'),
('Pratik Deshmukh','Male','Solapur','9876500177','pratik.deshmukh177@gmail.com','2025-06-20'),
('Sonali Kulkarni','Female','Satara','9876500178','sonali.kulkarni178@gmail.com','2025-06-22'),
('Amit More','Male','Aurangabad','9876500179','amit.more179@gmail.com','2025-06-25'),
('Rashmi Patil','Female','Thane','9876500180','rashmi.patil180@gmail.com','2025-06-28');

INSERT INTO customers
(customer_name, gender, city, phone, email, registration_date)
VALUES
('Yash Chavan','Male','Pune','9876500181','yash.chavan181@gmail.com','2025-07-01'),
('Vaidehi More','Female','Mumbai','9876500182','vaidehi.more182@gmail.com','2025-07-03'),
('Nikhil Patwardhan','Male','Nashik','9876500183','nikhil.patwardhan183@gmail.com','2025-07-05'),
('Anuja Patil','Female','Nagpur','9876500184','anuja.patil184@gmail.com','2025-07-08'),
('Harshal Kulkarni','Male','Ahmednagar','9876500185','harshal.kulkarni185@gmail.com','2025-07-10'),
('Rutuja Chavan','Female','Kolhapur','9876500186','rutuja.chavan186@gmail.com','2025-07-12'),
('Amol More','Male','Solapur','9876500187','amol.more187@gmail.com','2025-07-15'),
('Kanchan Jadhav','Female','Satara','9876500188','kanchan.jadhav188@gmail.com','2025-07-18'),
('Tejas Pawar','Male','Aurangabad','9876500189','tejas.pawar189@gmail.com','2025-07-20'),
('Pallavi Kulkarni','Female','Thane','9876500190','pallavi.kulkarni190@gmail.com','2025-07-22');

INSERT INTO customers
(customer_name, gender, city, phone, email, registration_date)
VALUES
('Rohan More','Male','Pune','9876500191','rohan.more191@gmail.com','2025-07-25'),
('Ankita Patil','Female','Mumbai','9876500192','ankita.patil192@gmail.com','2025-07-27'),
('Swapnil Chavan','Male','Nashik','9876500193','swapnil.chavan193@gmail.com','2025-07-30'),
('Snehal Jadhav','Female','Nagpur','9876500194','snehal.jadhav194@gmail.com','2025-08-02'),
('Siddharth Pawar','Male','Ahmednagar','9876500195','siddharth.pawar195@gmail.com','2025-08-05'),
('Aarti Deshmukh','Female','Kolhapur','9876500196','aarti.deshmukh196@gmail.com','2025-08-08'),
('Vivek Patil','Male','Solapur','9876500197','vivek.patil197@gmail.com','2025-08-10'),
('Shreya More','Female','Satara','9876500198','shreya.more198@gmail.com','2025-08-12'),
('Kiran Kulkarni','Male','Aurangabad','9876500199','kiran.kulkarni199@gmail.com','2025-08-15'),
('Mansi Chavan','Female','Thane','9876500200','mansi.chavan200@gmail.com','2025-08-18');

INSERT INTO products (product_name, category, brand, price, stock)
VALUES
('Samsung Galaxy M35','Electronics','Samsung',18999.00,45),
('Redmi Note 13','Electronics','Xiaomi',16999.00,50),
('iPhone 15','Electronics','Apple',79999.00,20),
('OnePlus Nord CE4','Electronics','OnePlus',24999.00,35),
('Realme 13 Pro','Electronics','Realme',22999.00,40),
('Boat Rockerz 255','Electronics','Boat',1499.00,120),
('Sony WH-CH520','Electronics','Sony',4499.00,60),
('JBL Flip 6','Electronics','JBL',8999.00,30),
('Dell Inspiron 15','Electronics','Dell',58999.00,18),
('HP Pavilion 15','Electronics','HP',62999.00,15),
('Lenovo LOQ','Electronics','Lenovo',74999.00,12),
('Asus Vivobook 15','Electronics','Asus',55999.00,22),
('Canon EOS 1500D','Electronics','Canon',41999.00,10),
('Logitech G102 Mouse','Electronics','Logitech',1499.00,100),
('HP Wireless Mouse','Electronics','HP',899.00,90),
('Samsung 24 Monitor','Electronics','Samsung',9999.00,28),
('LG 27 Monitor','Electronics','LG',14999.00,20),
('Seagate 1TB HDD','Electronics','Seagate',3999.00,55),
('WD 1TB SSD','Electronics','Western Digital',6499.00,45),
('SanDisk 128GB Pen Drive','Electronics','SanDisk',899.00,110);

ALTER TABLE products
ADD COLUMN brand VARCHAR(50) NOT NULL AFTER category;

INSERT INTO products (product_name, category, brand, price, stock)
VALUES
('Apple AirPods 4','Electronics','Apple',13999.00,25),
('Boat Airdopes 311','Electronics','Boat',1499.00,80),
('Noise ColorFit Pro','Electronics','Noise',2999.00,60),
('Fire-Boltt Ninja','Electronics','Fire-Boltt',1999.00,75),
('Samsung Galaxy Watch 7','Electronics','Samsung',27999.00,15),
('Mi Smart Band 8','Electronics','Xiaomi',3499.00,50),
('Sony Bravia 43 TV','Electronics','Sony',42999.00,12),
('LG Smart TV 55','Electronics','LG',62999.00,10),
('Amazon Echo Dot','Electronics','Amazon',4499.00,40),
('Google Nest Mini','Electronics','Google',3999.00,35),
('Canon Pixma Printer','Electronics','Canon',7999.00,25),
('Epson EcoTank L3250','Electronics','Epson',16499.00,18),
('TP-Link WiFi Router','Electronics','TP-Link',2499.00,65),
('Mi Power Bank 20000','Electronics','Xiaomi',2199.00,80),
('Boat Stone 350','Electronics','Boat',1799.00,70),
('Philips Hair Dryer','Electronics','Philips',1899.00,55),
('Prestige Induction Cooktop','Electronics','Prestige',3299.00,35),
('Havells Electric Kettle','Electronics','Havells',1499.00,50),
('Bajaj Mixer Grinder','Electronics','Bajaj',3499.00,30),
('Usha Table Fan','Electronics','Usha',2499.00,40);

INSERT INTO products (product_name, category, brand, price, stock)
VALUES
('Men Round Neck T-Shirt','Clothing','Puma',799.00,100),
('Men Casual Shirt','Clothing','Levis',1499.00,60),
('Women Kurti','Clothing','Biba',1299.00,70),
('Women Jeans','Clothing','Levis',1999.00,45),
('Men Formal Trousers','Clothing','Peter England',1799.00,50),
('Women Saree','Clothing','W for Woman',2499.00,40),
('Boys Hoodie','Clothing','HRX',999.00,55),
('Girls Top','Clothing','Zara',1199.00,65),
('Men Denim Jacket','Clothing','Levis',3499.00,25),
('Women Jacket','Clothing','Allen Solly',2999.00,20),
('Sports Track Pant','Clothing','Nike',1599.00,35),
('Cotton Shorts','Clothing','Adidas',899.00,75),
('Men Blazer','Clothing','Louis Philippe',4999.00,15),
('Women Leggings','Clothing','Jockey',699.00,90),
('School Uniform Shirt','Clothing','Raymond',599.00,80),
('School Uniform Pant','Clothing','Raymond',699.00,80),
('Men Sweatshirt','Clothing','Roadster',1499.00,45),
('Women Sweatshirt','Clothing','H&M',1699.00,40),
('Men Socks Pack','Clothing','Nike',499.00,120),
('Women Scarf','Clothing','FabIndia',599.00,70);

INSERT INTO products (product_name, category, brand, price, stock)
VALUES
('Basmati Rice 5kg','Grocery','India Gate',699.00,50),
('Wheat Flour 10kg','Grocery','Aashirvaad',549.00,65),
('Sugar 5kg','Grocery','Madhur',299.00,80),
('Sunflower Oil 5L','Grocery','Fortune',899.00,40),
('Toor Dal 2kg','Grocery','Tata Sampann',349.00,70),
('Moong Dal 2kg','Grocery','Tata Sampann',319.00,75),
('Tea 1kg','Grocery','Tata Tea',549.00,45),
('Coffee 500g','Grocery','Nescafe',499.00,50),
('Salt 1kg','Grocery','Tata Salt',28.00,200),
('Turmeric Powder','Grocery','Everest',65.00,120),
('Red Chilli Powder','Grocery','Everest',85.00,110),
('Coriander Powder','Grocery','Catch',75.00,90),
('Maggi Noodles Pack','Grocery','Nestle',168.00,150),
('Biscuits Family Pack','Grocery','Parle',120.00,180),
('Oats 1kg','Grocery','Quaker',249.00,60),
('Corn Flakes','Grocery','Kellogg''s',349.00,55),
('Peanut Butter','Grocery','Pintola',299.00,50),
('Honey 500g','Grocery','Dabur',275.00,65),
('Milk Powder','Grocery','Amul',399.00,45),
('Green Tea','Grocery','Lipton',220.00,70);

INSERT INTO products (product_name, category, brand, price, stock)
VALUES
('Office Chair','Furniture','Nilkamal',5499.00,25),
('Study Table','Furniture','Godrej Interio',7499.00,20),
('Wooden Bed','Furniture','HomeTown',18999.00,10),
('Dining Table 4 Seater','Furniture','Durian',15999.00,12),
('Sofa Set 3 Seater','Furniture','Urban Ladder',24999.00,8),
('Bookshelf','Furniture','IKEA',4999.00,30),
('TV Unit','Furniture','Home Centre',7999.00,18),
('Wardrobe 3 Door','Furniture','Godrej',17999.00,15),
('Computer Table','Furniture','Nilkamal',4299.00,22),
('Coffee Table','Furniture','Urban Ladder',3499.00,28),
('Plastic Chair','Furniture','Supreme',899.00,80),
('Recliner Chair','Furniture','Durian',21999.00,5),
('Wooden Stool','Furniture','HomeTown',999.00,60),
('Shoe Rack','Furniture','IKEA',2499.00,40),
('Kitchen Cabinet','Furniture','Godrej',12499.00,10),
('Side Table','Furniture','Urban Ladder',2999.00,35),
('Bean Bag','Furniture','Solimo',1999.00,45),
('Folding Table','Furniture','Cello',2499.00,30),
('Dressing Table','Furniture','Home Centre',9999.00,12),
('Office Desk','Furniture','Godrej Interio',11499.00,15);

INSERT INTO products (product_name, category, brand, price, stock)
VALUES
('Pressure Cooker 5L','Home & Kitchen','Prestige',2499.00,35),
('Non-Stick Fry Pan','Home & Kitchen','Prestige',899.00,60),
('Gas Stove 3 Burner','Home & Kitchen','Sunflame',3999.00,20),
('Dinner Set 32 Pieces','Home & Kitchen','Cello',2499.00,18),
('Water Bottle Steel','Home & Kitchen','Milton',599.00,100),
('Vacuum Flask','Home & Kitchen','Milton',899.00,55),
('Food Storage Container Set','Home & Kitchen','Cello',799.00,70),
('Mixer Grinder','Home & Kitchen','Philips',4499.00,22),
('Ceiling Fan','Home & Kitchen','Havells',2899.00,30),
('LED Bulb 9W','Home & Kitchen','Philips',199.00,150),
('Emergency Light','Home & Kitchen','Bajaj',1299.00,40),
('Wall Clock','Home & Kitchen','Ajanta',599.00,65),
('Room Heater','Home & Kitchen','Usha',2499.00,18),
('Iron Box','Home & Kitchen','Philips',1699.00,30),
('Vacuum Cleaner','Home & Kitchen','Eureka Forbes',7499.00,12),
('Air Cooler','Home & Kitchen','Symphony',9999.00,10),
('Water Purifier','Home & Kitchen','Kent',15999.00,8),
('Mosquito Racket','Home & Kitchen','Hit',499.00,80),
('Clothes Drying Stand','Home & Kitchen','Bathla',1999.00,35),
('Plastic Bucket','Home & Kitchen','Cello',299.00,120);

INSERT INTO products (product_name, category, brand, price, stock)
VALUES
('Cricket Bat','Sports','SG',2499.00,30),
('Cricket Ball','Sports','SG',399.00,100),
('Football','Sports','Nivia',899.00,50),
('Basketball','Sports','Cosco',999.00,40),
('Badminton Racket','Sports','Yonex',1999.00,35),
('Shuttlecock Pack','Sports','Yonex',499.00,80),
('Tennis Ball Pack','Sports','Cosco',349.00,90),
('Skipping Rope','Sports','Decathlon',299.00,120),
('Yoga Mat','Sports','Boldfit',799.00,60),
('Dumbbell 5kg','Sports','Kore',1499.00,30),
('Treadmill','Sports','PowerMax',34999.00,5),
('Exercise Cycle','Sports','Fitkit',18999.00,8),
('Gym Gloves','Sports','Strauss',499.00,75),
('Resistance Band','Sports','Boldfit',699.00,60),
('Volleyball','Sports','Nivia',799.00,40),
('Table Tennis Bat','Sports','Stag',999.00,35),
('Helmet','Sports','Cosco',1299.00,25),
('Knee Guard','Sports','Nike',699.00,50),
('Sports Bottle','Sports','Puma',399.00,100),
('Chess Board','Sports','Funskool',799.00,25);

INSERT INTO products (product_name, category, brand, price, stock)
VALUES
('Face Wash','Beauty','Himalaya',199.00,100),
('Shampoo','Beauty','Dove',349.00,80),
('Hair Oil','Beauty','Parachute',199.00,90),
('Body Lotion','Beauty','Nivea',299.00,70),
('Soap Pack','Beauty','Lux',180.00,120),
('Toothpaste','Beauty','Colgate',120.00,150),
('Toothbrush','Beauty','Oral-B',99.00,140),
('Face Cream','Beauty','Ponds',249.00,80),
('Perfume','Beauty','Fogg',499.00,60),
('Deodorant','Beauty','Nivea',299.00,70),
('Lip Balm','Beauty','Maybelline',199.00,90),
('Sunscreen SPF50','Beauty','Lotus',399.00,50),
('Face Serum','Beauty','Minimalist',599.00,45),
('Beard Trimmer','Beauty','Philips',1799.00,25),
('Hair Straightener','Beauty','Philips',2499.00,20),
('Hair Comb','Beauty','Vega',99.00,120),
('Nail Cutter','Beauty','Vega',149.00,110),
('Hand Wash','Beauty','Dettol',149.00,130),
('Sanitizer','Beauty','Lifebuoy',99.00,150),
('Wet Wipes','Beauty','Johnson & Johnson',199.00,90);

INSERT INTO products (product_name, category, brand, price, stock)
VALUES
('Notebook A4 200 Pages','Stationery','Classmate',120.00,200),
('Ball Pen Pack','Stationery','Reynolds',80.00,250),
('Gel Pen Pack','Stationery','Cello',120.00,180),
('Pencil Box','Stationery','Camlin',150.00,100),
('Geometry Box','Stationery','Camlin',250.00,80),
('Sketch Pen Set','Stationery','Faber-Castell',350.00,60),
('Color Pencil Set','Stationery','DOMS',220.00,70),
('A4 Paper Ream','Stationery','JK Copier',350.00,120),
('Stapler','Stationery','Kangaro',180.00,90),
('Staple Pins','Stationery','Kangaro',40.00,250),
('Highlighter Set','Stationery','Faber-Castell',280.00,70),
('White Board Marker','Stationery','Camlin',60.00,150),
('Permanent Marker','Stationery','Luxor',80.00,120),
('File Folder','Stationery','Solo',120.00,100),
('Clipboard','Stationery','Solo',180.00,80),
('Glue Stick','Stationery','Fevicol',50.00,150),
('Scissors','Stationery','Maped',140.00,90),
('Eraser Pack','Stationery','Natraj',40.00,220),
('Sharpener Pack','Stationery','Natraj',35.00,220),
('Sticky Notes','Stationery','3M',180.00,100);

INSERT INTO products (product_name, category, brand, price, stock)
VALUES
('Mineral Water 1L','Daily Essentials','Bisleri',20.00,500),
('Soft Drink 750ml','Daily Essentials','Coca-Cola',45.00,250),
('Orange Juice 1L','Daily Essentials','Real',120.00,120),
('Mango Juice 1L','Daily Essentials','Tropicana',130.00,110),
('Butter 500g','Daily Essentials','Amul',280.00,70),
('Cheese Slices','Daily Essentials','Amul',220.00,80),
('Curd 1kg','Daily Essentials','Mother Dairy',95.00,100),
('Bread','Daily Essentials','Britannia',45.00,150),
('Eggs Pack of 12','Daily Essentials','Suguna',90.00,140),
('Potato 5kg','Daily Essentials','Fresh Farm',180.00,90),
('Onion 5kg','Daily Essentials','Fresh Farm',200.00,80),
('Tomato 2kg','Daily Essentials','Fresh Farm',80.00,100),
('Banana Dozen','Daily Essentials','Fresh Farm',70.00,120),
('Apple 1kg','Daily Essentials','Fresh Farm',180.00,90),
('Orange 1kg','Daily Essentials','Fresh Farm',120.00,90),
('Milk 1L','Daily Essentials','Amul',68.00,180),
('Paneer 500g','Daily Essentials','Amul',220.00,70),
('Brown Bread','Daily Essentials','Harvest Gold',55.00,90),
('Green Peas 1kg','Daily Essentials','Fresh Farm',140.00,70),
('Carrot 1kg','Daily Essentials','Fresh Farm',60.00,100);

INSERT INTO orders
(customer_id, product_id, quantity, payment_method, order_status, order_date)
VALUES
(1,15,2,'UPI','Delivered','2025-01-05'),
(2,34,1,'Card','Delivered','2025-01-06'),
(3,78,3,'Cash','Pending','2025-01-07'),
(4,120,1,'Net Banking','Delivered','2025-01-08'),
(5,56,2,'UPI','Cancelled','2025-01-09'),
(6,89,4,'Card','Delivered','2025-01-10'),
(7,167,1,'Cash','Delivered','2025-01-11'),
(8,143,2,'UPI','Pending','2025-01-12'),
(9,198,5,'Card','Delivered','2025-01-13'),
(10,25,1,'Cash','Delivered','2025-01-14'),
(11,63,2,'UPI','Delivered','2025-01-15'),
(12,172,3,'Net Banking','Delivered','2025-01-16'),
(13,111,2,'Card','Pending','2025-01-17'),
(14,95,1,'Cash','Delivered','2025-01-18'),
(15,44,4,'UPI','Delivered','2025-01-19'),
(16,183,2,'Card','Cancelled','2025-01-20'),
(17,137,3,'Cash','Delivered','2025-01-21'),
(18,72,1,'UPI','Delivered','2025-01-22'),
(19,8,2,'Net Banking','Pending','2025-01-23'),
(20,154,5,'Card','Delivered','2025-01-24');

INSERT INTO orders
(customer_id, product_id, quantity, payment_method, order_status, order_date)
VALUES
(21,39,2,'Cash','Delivered','2025-01-25'),
(22,180,1,'UPI','Delivered','2025-01-26'),
(23,65,3,'Card','Pending','2025-01-27'),
(24,101,2,'Net Banking','Delivered','2025-01-28'),
(25,87,4,'UPI','Delivered','2025-01-29'),
(26,142,1,'Cash','Cancelled','2025-01-30'),
(27,59,2,'Card','Delivered','2025-01-31'),
(28,194,5,'UPI','Delivered','2025-02-01'),
(29,119,2,'Cash','Pending','2025-02-02'),
(30,13,1,'Card','Delivered','2025-02-03'),
(31,170,3,'Net Banking','Delivered','2025-02-04'),
(32,81,2,'UPI','Delivered','2025-02-05'),
(33,48,1,'Cash','Pending','2025-02-06'),
(34,156,4,'Card','Delivered','2025-02-07'),
(35,97,2,'UPI','Delivered','2025-02-08'),
(36,28,1,'Cash','Cancelled','2025-02-09'),
(37,134,3,'Card','Delivered','2025-02-10'),
(38,200,2,'UPI','Delivered','2025-02-11'),
(39,90,5,'Net Banking','Pending','2025-02-12'),
(40,53,1,'Card','Delivered','2025-02-13');

ALTER TABLE orders
ADD COLUMN total_amount DECIMAL(10,2) AFTER quantity;

UPDATE orders o
JOIN products p
ON o.product_id = p.product_id
SET o.total_amount = o.quantity * p.price;

INSERT INTO orders
(customer_id, product_id, quantity, total_amount, payment_method, order_status, order_date)
VALUES
(41,12,1,55999.00,'UPI','Delivered','2025-02-14'),
(42,75,2,638.00,'Card','Delivered','2025-02-15'),
(43,165,3,750.00,'Cash','Pending','2025-02-16'),
(44,98,1,9999.00,'Net Banking','Delivered','2025-02-17'),
(45,22,2,2998.00,'UPI','Delivered','2025-02-18'),
(46,145,4,1196.00,'Cash','Cancelled','2025-02-19'),
(47,182,5,225.00,'Card','Delivered','2025-02-20'),
(48,35,1,3999.00,'UPI','Delivered','2025-02-21'),
(49,111,2,5798.00,'Net Banking','Pending','2025-02-22'),
(50,58,1,220.00,'Cash','Delivered','2025-02-23'),
(51,6,3,4497.00,'UPI','Delivered','2025-02-24'),
(52,91,2,10998.00,'Card','Delivered','2025-02-25'),
(53,131,1,2499.00,'Cash','Pending','2025-02-26'),
(54,171,4,480.00,'UPI','Delivered','2025-02-27'),
(55,27,2,85998.00,'Net Banking','Delivered','2025-02-28'),
(56,83,1,18999.00,'Card','Cancelled','2025-03-01'),
(57,193,5,900.00,'Cash','Delivered','2025-03-02'),
(58,147,2,4998.00,'UPI','Delivered','2025-03-03'),
(59,102,3,7497.00,'Card','Pending','2025-03-04'),
(60,44,1,1999.00,'Cash','Delivered','2025-03-05');

UPDATE orders o
JOIN products p
ON o.product_id = p.product_id
SET o.total_amount = p.price * o.quantity
WHERE o.total_amount IS NULL;

INSERT INTO orders
(customer_id, product_id, quantity, payment_method, order_status, order_date)
VALUES
(61,14,2,'Card','Delivered','2025-03-06'),
(62,36,1,'UPI','Delivered','2025-03-07'),
(63,77,4,'Cash','Pending','2025-03-08'),
(64,123,2,'Net Banking','Delivered','2025-03-09'),
(65,99,1,'UPI','Delivered','2025-03-10'),
(66,184,3,'Card','Delivered','2025-03-11'),
(67,150,2,'Cash','Cancelled','2025-03-12'),
(68,52,1,'UPI','Delivered','2025-03-13'),
(69,95,5,'Card','Pending','2025-03-14'),
(70,7,2,'Cash','Delivered','2025-03-15'),
(71,161,1,'UPI','Delivered','2025-03-16'),
(72,115,2,'Net Banking','Delivered','2025-03-17'),
(73,39,3,'Card','Pending','2025-03-18'),
(74,88,1,'Cash','Delivered','2025-03-19'),
(75,176,2,'UPI','Delivered','2025-03-20'),
(76,140,4,'Card','Cancelled','2025-03-21'),
(77,64,1,'Cash','Delivered','2025-03-22'),
(78,108,3,'UPI','Delivered','2025-03-23'),
(79,199,2,'Net Banking','Pending','2025-03-24'),
(80,25,1,'Card','Delivered','2025-03-25');

INSERT INTO orders
(customer_id, product_id, quantity, payment_method, order_status, order_date)
VALUES
(81,18,2,'UPI','Delivered','2025-03-26'),
(82,45,1,'Card','Delivered','2025-03-27'),
(83,132,3,'Cash','Pending','2025-03-28'),
(84,67,2,'Net Banking','Delivered','2025-03-29'),
(85,109,1,'UPI','Delivered','2025-03-30'),
(86,191,2,'Card','Delivered','2025-03-31'),
(87,83,4,'Cash','Cancelled','2025-04-01'),
(88,51,1,'UPI','Delivered','2025-04-02'),
(89,173,3,'Card','Pending','2025-04-03'),
(90,26,2,'Cash','Delivered','2025-04-04'),
(91,154,1,'UPI','Delivered','2025-04-05'),
(92,98,5,'Net Banking','Delivered','2025-04-06'),
(93,142,2,'Card','Pending','2025-04-07'),
(94,79,1,'Cash','Delivered','2025-04-08'),
(95,6,2,'UPI','Delivered','2025-04-09'),
(96,184,3,'Card','Cancelled','2025-04-10'),
(97,121,1,'Cash','Delivered','2025-04-11'),
(98,37,2,'UPI','Delivered','2025-04-12'),
(99,165,4,'Net Banking','Pending','2025-04-13'),
(100,92,1,'Card','Delivered','2025-04-14');

INSERT INTO orders
(customer_id, product_id, quantity, payment_method, order_status, order_date)
VALUES
(101,11,2,'Cash','Delivered','2025-04-15'),
(102,146,1,'UPI','Delivered','2025-04-16'),
(103,58,3,'Card','Pending','2025-04-17'),
(104,177,2,'Net Banking','Delivered','2025-04-18'),
(105,33,1,'Cash','Delivered','2025-04-19'),
(106,94,2,'UPI','Cancelled','2025-04-20'),
(107,188,5,'Card','Delivered','2025-04-21'),
(108,74,1,'Cash','Delivered','2025-04-22'),
(109,126,2,'UPI','Pending','2025-04-23'),
(110,42,3,'Card','Delivered','2025-04-24'),
(111,170,1,'Net Banking','Delivered','2025-04-25'),
(112,59,2,'Cash','Delivered','2025-04-26'),
(113,138,4,'UPI','Pending','2025-04-27'),
(114,85,1,'Card','Delivered','2025-04-28'),
(115,199,2,'Cash','Delivered','2025-04-29'),
(116,117,1,'UPI','Cancelled','2025-04-30'),
(117,23,3,'Card','Delivered','2025-05-01'),
(118,161,2,'Cash','Delivered','2025-05-02'),
(119,96,1,'Net Banking','Pending','2025-05-03'),
(120,55,4,'UPI','Delivered','2025-05-04');

SELECT COUNT(*) FROM customers;

SELECT COUNT(*) AS total_customers
FROM customers;

SELECT MIN(customer_id), MAX(customer_id)
FROM customers;

SELECT customer_id
FROM customers
WHERE customer_id BETWEEN 95 AND 115
ORDER BY customer_id;

SELECT customer_id
FROM customers
ORDER BY customer_id;

DELETE FROM customers
WHERE customer_id BETWEEN 201 AND 210;

INSERT INTO customers
(customer_id, customer_name, gender, city, phone, email, registration_date)
VALUES
(111,'Kiran Bhosale','Male','Pune','9876500111','kiran.bhosale111@gmail.com','2025-01-02'),
(112,'Pooja More','Female','Mumbai','9876500112','pooja.more112@gmail.com','2025-01-05'),
(113,'Shubham Patil','Male','Nashik','9876500113','shubham.patil113@gmail.com','2025-01-08'),
(114,'Deepika Chavan','Female','Nagpur','9876500114','deepika.chavan114@gmail.com','2025-01-10'),
(115,'Aniket Kulkarni','Male','Ahmednagar','9876500115','aniket.kulkarni115@gmail.com','2025-01-12'),
(116,'Rutuja Shinde','Female','Kolhapur','9876500116','rutuja.shinde116@gmail.com','2025-01-15'),
(117,'Harish Pawar','Male','Solapur','9876500117','harish.pawar117@gmail.com','2025-01-18'),
(118,'Neha Patil','Female','Satara','9876500118','neha.patil118@gmail.com','2025-01-20'),
(119,'Akash Deshpande','Male','Aurangabad','9876500119','akash.deshpande119@gmail.com','2025-01-22'),
(120,'Monika More','Female','Thane','9876500120','monika.more120@gmail.com','2025-01-25');

SELECT customer_id, customer_name, phone
FROM customers
WHERE phone = '9876500111';

SELECT customer_id, customer_name
FROM customers
WHERE customer_id BETWEEN 100 AND 130
ORDER BY customer_id;

INSERT INTO customers
(customer_id, customer_name, gender, city, phone, email, registration_date)
VALUES
(111,'Kiran Bhosale','Male','Pune','9876510111','kiran111@gmail.com','2025-01-02'),
(112,'Pooja More','Female','Mumbai','9876510112','pooja112@gmail.com','2025-01-05'),
(113,'Shubham Patil','Male','Nashik','9876510113','shubham113@gmail.com','2025-01-08'),
(114,'Deepika Chavan','Female','Nagpur','9876510114','deepika114@gmail.com','2025-01-10'),
(115,'Aniket Kulkarni','Male','Ahmednagar','9876510115','aniket115@gmail.com','2025-01-12'),
(116,'Rutuja Shinde','Female','Kolhapur','9876510116','rutuja116@gmail.com','2025-01-15'),
(117,'Harish Pawar','Male','Solapur','9876510117','harish117@gmail.com','2025-01-18'),
(118,'Neha Patil','Female','Satara','9876510118','neha118@gmail.com','2025-01-20'),
(119,'Akash Deshpande','Male','Aurangabad','9876510119','akash119@gmail.com','2025-01-22'),
(120,'Monika More','Female','Thane','9876510120','monika120@gmail.com','2025-01-25');

SELECT COUNT(*) FROM customers;

SELECT COUNT(*) AS total_customers
FROM customers;

SELECT customer_id, phone
FROM customers
WHERE phone LIKE '98765101%';

SELECT customer_id
FROM customers
WHERE customer_id BETWEEN 111 AND 120;

SELECT customer_id
FROM customers
ORDER BY customer_id;

INSERT INTO customers
(customer_id, customer_name, gender, city, phone, email, registration_date)
VALUES
(151,'Amit Patil','Male','Pune','9876520151','amit151@gmail.com','2025-04-15'),
(152,'Riya Kulkarni','Female','Mumbai','9876520152','riya152@gmail.com','2025-04-17'),
(153,'Siddhesh More','Male','Nashik','9876520153','siddhesh153@gmail.com','2025-04-20'),
(154,'Vaishali Chavan','Female','Nagpur','9876520154','vaishali154@gmail.com','2025-04-22'),
(155,'Nilesh Jadhav','Male','Ahmednagar','9876520155','nilesh155@gmail.com','2025-04-25'),
(156,'Pallavi Patil','Female','Kolhapur','9876520156','pallavi156@gmail.com','2025-04-27'),
(157,'Kunal Deshmukh','Male','Solapur','9876520157','kunal157@gmail.com','2025-04-30'),
(158,'Aishwarya More','Female','Satara','9876520158','aishwarya158@gmail.com','2025-05-02'),
(159,'Rohit Pawar','Male','Aurangabad','9876520159','rohit159@gmail.com','2025-05-05'),
(160,'Neha Chavan','Female','Thane','9876520160','neha160@gmail.com','2025-05-08');

SELECT COUNT(*) FROM customers;

SELECT MIN(customer_id), MAX(customer_id)
FROM customers;

INSERT INTO orders
(customer_id, product_id, quantity, payment_method, order_status, order_date)
VALUES
(121,18,2,'UPI','Delivered','2025-05-05'),
(122,145,1,'Card','Delivered','2025-05-06'),
(123,67,3,'Cash','Pending','2025-05-07'),
(124,89,2,'Net Banking','Delivered','2025-05-08'),
(125,132,1,'UPI','Delivered','2025-05-09'),
(126,45,2,'Cash','Cancelled','2025-05-10'),
(127,177,1,'Card','Delivered','2025-05-11'),
(128,23,4,'UPI','Delivered','2025-05-12'),
(129,94,2,'Net Banking','Pending','2025-05-13'),
(130,151,1,'Cash','Delivered','2025-05-14'),
(131,62,3,'UPI','Delivered','2025-05-15'),
(132,180,2,'Card','Delivered','2025-05-16'),
(133,39,1,'Cash','Pending','2025-05-17'),
(134,108,2,'UPI','Delivered','2025-05-18'),
(135,171,5,'Net Banking','Delivered','2025-05-19'),
(136,56,1,'Card','Cancelled','2025-05-20'),
(137,198,2,'Cash','Delivered','2025-05-21'),
(138,77,3,'UPI','Delivered','2025-05-22'),
(139,140,1,'Card','Pending','2025-05-23'),
(140,11,2,'Cash','Delivered','2025-05-24');

INSERT INTO orders
(customer_id, product_id, quantity, payment_method, order_status, order_date)
VALUES
(161,42,2,'UPI','Delivered','2025-06-14'),
(162,118,1,'Card','Delivered','2025-06-15'),
(163,87,3,'Cash','Pending','2025-06-16'),
(164,156,2,'Net Banking','Delivered','2025-06-17'),
(165,19,1,'UPI','Delivered','2025-06-18'),
(166,172,4,'Cash','Cancelled','2025-06-19'),
(167,64,2,'Card','Delivered','2025-06-20'),
(168,143,1,'UPI','Delivered','2025-06-21'),
(169,96,3,'Net Banking','Pending','2025-06-22'),
(170,55,2,'Cash','Delivered','2025-06-23'),
(171,181,1,'UPI','Delivered','2025-06-24'),
(172,33,2,'Card','Delivered','2025-06-25'),
(173,125,3,'Cash','Pending','2025-06-26'),
(174,76,1,'Net Banking','Delivered','2025-06-27'),
(175,194,2,'UPI','Delivered','2025-06-28'),
(176,102,4,'Card','Cancelled','2025-06-29'),
(177,48,1,'Cash','Delivered','2025-06-30'),
(178,139,2,'UPI','Delivered','2025-07-01'),
(179,11,3,'Card','Pending','2025-07-02'),
(180,159,1,'Cash','Delivered','2025-07-03');

INSERT INTO orders
(customer_id, product_id, quantity, payment_method, order_status, order_date)
VALUES
(181,91,2,'UPI','Delivered','2025-07-04'),
(182,21,1,'Card','Delivered','2025-07-05'),
(183,167,4,'Cash','Pending','2025-07-06'),
(184,80,2,'Net Banking','Delivered','2025-07-07'),
(185,144,3,'UPI','Delivered','2025-07-08'),
(186,61,1,'Cash','Cancelled','2025-07-09'),
(187,115,2,'Card','Delivered','2025-07-10'),
(188,198,1,'UPI','Delivered','2025-07-11'),
(189,70,3,'Net Banking','Pending','2025-07-12'),
(190,27,2,'Cash','Delivered','2025-07-13'),
(191,154,1,'UPI','Delivered','2025-07-14'),
(192,39,2,'Card','Delivered','2025-07-15'),
(193,176,5,'Cash','Pending','2025-07-16'),
(194,57,1,'Net Banking','Delivered','2025-07-17'),
(195,120,2,'UPI','Delivered','2025-07-18'),
(196,8,3,'Card','Cancelled','2025-07-19'),
(197,188,1,'Cash','Delivered','2025-07-20'),
(198,99,2,'UPI','Delivered','2025-07-21'),
(199,46,1,'Card','Pending','2025-07-22'),
(200,131,4,'Cash','Delivered','2025-07-23');

SELECT *
FROM customers;

SELECT product_name, price
FROM products;

SELECT *
FROM orders
WHERE order_status = 'Delivered';

SELECT product_name, category, price
FROM products
LIMIT 10;

SELECT *
FROM orders
WHERE order_status='Delivered'
LIMIT 10;

SELECT product_name, brand, price
FROM products
WHERE price > 20000;


