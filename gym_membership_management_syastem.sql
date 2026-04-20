 show databases
 create database gym_db;
 use gym_db;
 
 create table Members(
    member_id int primary key,
    member_name varchar(100) not null,
    email varchar(100) unique,
    phone varchar(15),
    join_date date
);
desc members;
select * from members;

create table Trainers(
    trainer_id int primary key,
    trainer_name varchar(100),
    specialization varchar(100),
    phone varchar(15)
);
desc trainers;
select * from trainers;

create table Plans(
    plan_id int primary key,
    plan_name varchar(100),
    duration int,
    price decimal(10,2)
);
desc plans;
select * from plans;

create table Memberships(
    membership_id int primary key,
    member_id int,
    plan_id int,
    start_date date,
    end_date date,
    foreign key (member_id) references Members(member_id),
    foreign key (plan_id) references Plans(plan_id)
);
desc memberships;
select * from memberships;

create table Payments(
    payment_id int primary key,
    member_id int,
    amount decimal(10,2),
    payment_date date,
    status varchar(20),
    foreign key (member_id) references Members(member_id)
);
desc payments;
select * from payments;

INSERT INTO Members VALUES
(1,'Karthik','karthik@gmail.com','9000000001','2024-01-10'),
(2,'Ravi','ravi@gmail.com','9000000002','2024-01-15'),
(3,'Anil','anil@gmail.com','9000000003','2024-02-01'),
(4,'Suresh','suresh@gmail.com','9000000004','2024-02-10'),
(5,'Mahesh','mahesh@gmail.com','9000000005','2024-02-20'),
(6,'Ramesh','ramesh@gmail.com','9000000006','2024-03-05'),
(7,'Naresh','naresh@gmail.com','9000000007','2024-03-10'),
(8,'Vikram','vikram@gmail.com','9000000008','2024-03-15'),
(9,'Arjun','arjun@gmail.com','9000000009','2024-03-20'),
(10,'Kiran','kiran@gmail.com','9000000010','2024-04-01'),
(11,'Rahul','rahul@gmail.com','9000000011','2024-04-05'),
(12,'Manoj','manoj@gmail.com','9000000012','2024-04-10'),
(13,'Deepak','deepak@gmail.com','9000000013','2024-04-15'),
(14,'Ajay','ajay@gmail.com','9000000014','2024-04-20'),
(15,'Vinay','vinay@gmail.com','9000000015','2024-04-25'),
(16,'Tarun','tarun@gmail.com','9000000016','2024-05-01'),
(17,'Rohit','rohit@gmail.com','9000000017','2024-05-05'),
(18,'Nikhil','nikhil@gmail.com','9000000018','2024-05-10'),
(19,'Varun','varun@gmail.com','9000000019','2024-05-15'),
(20,'Pavan','pavan@gmail.com','9000000020','2024-05-20');
select * from members;

INSERT INTO Plans VALUES
(1,'Basic',30,3000),
(2,'Standard',90,6000),
(3,'Premium',180,12000),
(4,'Weight Loss',60,5000),
(5,'Muscle Gain',120,9000),
(6,'Cardio Special',45,4000);
select * from plans;

INSERT INTO Trainers VALUES
(1,'John','Weight Training','9111111111'),
(2,'David','Cardio','9222222222'),
(3,'Arun','Yoga','9333333333'),
(4,'Kumar','CrossFit','9444444444'),
(5,'Rakesh','Strength','9555555555');
select * from trainers;

INSERT INTO Memberships VALUES
(1,1,2,'2024-01-10','2024-04-10'),
(2,2,1,'2024-01-15','2024-02-15'),
(3,3,3,'2024-02-01','2024-08-01'),
(4,4,4,'2024-02-10','2024-04-10'),
(5,5,5,'2024-02-20','2024-06-20'),
(6,6,6,'2024-03-05','2024-04-20'),
(7,7,2,'2024-03-10','2024-06-10'),
(8,8,3,'2024-03-15','2024-09-15'),
(9,9,1,'2024-03-20','2024-04-20'),
(10,10,4,'2024-04-01','2024-06-01'),
(11,11,5,'2024-04-05','2024-08-05'),
(12,12,6,'2024-04-10','2024-05-25'),
(13,13,2,'2024-04-15','2024-07-15'),
(14,14,3,'2024-04-20','2024-10-20'),
(15,15,1,'2024-04-25','2024-05-25'),
(16,16,4,'2024-05-01','2024-07-01'),
(17,17,5,'2024-05-05','2024-09-05'),
(18,18,6,'2024-05-10','2024-06-25'),
(19,19,2,'2024-05-15','2024-08-15'),
(20,20,3,'2024-05-20','2024-11-20');
select * from memberships;

INSERT INTO Payments VALUES
(1,1,6000,'2024-01-10','Paid'),
(2,2,3000,'2024-01-15','Paid'),
(3,3,12000,'2024-02-01','Paid'),
(4,4,5000,'2024-02-10','Paid'),
(5,5,9000,'2024-02-20','Pending'),
(6,6,4000,'2024-03-05','Paid'),
(7,7,6000,'2024-03-10','Paid'),
(8,8,12000,'2024-03-15','Paid'),
(9,9,3000,'2024-03-20','Paid'),
(10,10,5000,'2024-04-01','Pending'),
(11,11,9000,'2024-04-05','Paid'),
(12,12,4000,'2024-04-10','Paid'),
(13,13,6000,'2024-04-15','Paid'),
(14,14,12000,'2024-04-20','Paid'),
(15,15,3000,'2024-04-25','Paid'),
(16,16,5000,'2024-05-01','Pending'),
(17,17,9000,'2024-05-05','Paid'),
(18,18,4000,'2024-05-10','Paid'),
(19,19,6000,'2024-05-15','Paid'),
(20,20,12000,'2024-05-20','Paid');
select * from payments;

#--Display all members--
SELECT * FROM Members;

#--Plans price > 5000--
select * from plans
where price > 5000;

#--Members joined after date--
select * from members
where join_date > 2024-02-01;

#--Active memberships--
select * from 

#--Active memberships--
SELECT * FROM Memberships
WHERE end_date > CURDATE();

#--Trainers with specialization--
SELECT * FROM Trainers
WHERE specialization = 'Cardio';

#--Member + Plan--
SELECT m.member_name, p.plan_name
FROM Members m
JOIN Memberships ms ON m.member_id = ms.member_id
JOIN Plans p ON ms.plan_id = p.plan_id;

#--Membership details--
SELECT m.member_name, p.plan_name, ms.start_date
FROM Memberships ms
JOIN Members m ON ms.member_id = m.member_id
JOIN Plans p ON ms.plan_id = p.plan_id;



#--AGGREGATE FUNCTIONS--
SELECT COUNT(*) FROM Members;

SELECT AVG(price) FROM Plans;

SELECT SUM(amount) FROM Payments;



#--Members without membership--
SELECT * FROM Members
WHERE member_id NOT IN (
    SELECT member_id FROM Memberships
);

#--Plans above average price--
SELECT * FROM Plans
WHERE price > (SELECT AVG(price) FROM Plans);

#--UPDATE & DELETE--
UPDATE Plans
SET price = 8000
WHERE plan_id = 2;

DELETE FROM Members
WHERE member_id = 3;

#--Membership View--
CREATE VIEW membership_view AS
SELECT m.member_name, p.plan_name, ms.start_date
FROM Memberships ms
JOIN Members m ON ms.member_id = m.member_id
JOIN Plans p ON ms.plan_id = p.plan_id;
SELECT * FROM membership_view;

#--Insert Member--
DELIMITER //

CREATE PROCEDURE add_member(
    IN name VARCHAR(100),
    IN email VARCHAR(100),
    IN phone VARCHAR(15),
    IN join_date DATE
)
BEGIN
    INSERT INTO Members(member_name,email,phone,join_date)
    VALUES(name,email,phone,join_date);
END //

DELIMITER ;


#---REOIRTS---

SELECT plan_id, COUNT(*) AS total_members
FROM Memberships
GROUP BY plan_id
ORDER BY total_members DESC
LIMIT 5;

#---Monthly Revenue---

SELECT MONTH(payment_date) AS month, SUM(amount)
FROM Payments
GROUP BY MONTH(payment_date);























