create database my_financialdb;
use my_financialdb;
create table customers(
Customer_ID INT PRIMARY KEY,
Customer_Name VARCHAR(100) NOT NULL,
Email VARCHAR(50) UNIQUE,
Phone int
);
INSERT INTO customers values (1,"Prathi","xyz@gmail.com",7259310554),(2,"Teju","abc@gmail.com",6363287561);
SELECT * FROM customers;

create table accounts(
Account_ID INT PRIMARY KEY,
Customer_ID INT,
Account_type varchar(50) NOT NULL,
Balance decimal(10,2),
constraint accounts_bal check (balance>=0),
FOREIGN KEY (Customer_ID) references customers (Customer_ID)
);
INSERT INTO customers values (101,1,"saving", 1000.00), (102,"fixed", 2000.00);
select*from accounts;

create table transactions(
Transaction_id INT PRIMARY KEY,
Account_ID INT,
Transaction_date date,
Transaction_type VARCHAR(10),
Amount decimal(15,2),
constraint transaction_t CHECK (Transaction_type IN ('Credit', 'Debit')),
constraint transaction_ac check(amount>=0),
FOREIGN KEY (Account_ID) references accounts (Account_ID)
);
INSERT INTO customers values(1, '2026-08-07', 'Credit', 9000.00), (2, '2026-08-02', 'Debit', 4500.00);
SELECT*from transactions;
alter table customers
add address varchar(80);
alter table transactions
add phone int;
drop table amount;
