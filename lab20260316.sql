#transaction
#1 Create a database named BankDB
#and create a table account with the fields: account_id,
#account_holder,balance.
create database BankDB;
use BankDB;
create Table accounts(
account_id int primary key,
account_holder varchar(100)
balance decimal(10,2)
);
insert into account values
(1, 'Ram',50000),
(2, 'shyam', 30000),
(3, 'sita',20000);
#Write a transaction that transfer rs. 5000 from 
#Ram's account to shyam's account,
start transaction;

update account 
set balance = balance-500
where account_id=1;
update account 
set balance =balance+5
where account_id2;
commit;
#write a transaction that transfer rs.10000
#from shyam's account to sita's account and
#demonstrate the use of ROLLBACk.
start transaction;
update accounts
set balance = balance-10000
where account_id=2;
update accounts
set balance=balance+10000
where account_id=3
ROLLBACK ;
#write a transaction that demonstertes the use of 
#SAVEPOINT while updating account balance.
start transaction;
update account
set balance = balance -2000
where account_id=1;
savepoint sp1;
update account set balance = balance +2000
where account_id=2;
rollback to sp1;
commit;
#TRIGGERS 
#1 create a table employees
#with the fields:emp_id,name,salary.
create table employees(
emp_id int primary key,
name varchar(100),
salary decimal (10,2));
#2 Create another table salary_log to record employee 
#salary changes with fildes:log_id, emp_id,
#old_salary, new_salary, update_at.
create table salary_log(
log_id int auto_increment primary key,
emp_id int,
old_salary decimal(10,2),
new_salary decimal(10,2),
updated_at timestamp default current_timestamp
);
#Create a BEFORE insert trigger on employees
#that prevents inserting employees whose
#salary is less than 10000.
Delimiter $$
create trigger check_salary
before insert on emplooye
for each row
begin
if new.salary<10000 then 
signal sqlstate'45000'
set message_text= "salary must be atlest 10000";
end if;
end$$

Delimiter ;
#create an AFTER UPDATE trigger on employees
#that records salary change into the 
#


create trigger log_salary_upate
after update on employee
for each row
begin
insert into salary_log(emp_id,old_salary,new_salary)
values (old.emp_id,old.salary,new.salary);
end $$
Delimiter ;
#Stored procedure
#Create a stored procedure that retrieves
#all records from the employees table.
Delimiter $$
Create procedure getEmployees()
begin
select* from employees;
end $$
Delimiter ;
call getemployees();
#Create a stored procedure that inserts
#a new employees into the employeeas table
#using parameters
Delimiter $$
create procedure addEmployees(
In p_id int,
IN p_name varchar(100),
In p_salary decimal(10,2)
)
begin
insert into employees values(p_id,p_namw,P_salary);
end $$
Delimiter ;
call addEmployees (1, 'Hari', 20000);
#3 create a stored procedure that update the 
#salary of an employees based on employees ID.
delimiter $$
create procedure upateSalary(
in p_id int , in new_salary decimal (10,2))
begin 
update employees
set salary = new_salary 
where emp_id=p_id;
end $$
Delimiter ;
call updateSalary (1,30000);
#4 create a stored procedure that transfers
#money between two account using a transaction.
Delimiter $$
create procedure transferMoney(
in from_account int, in to_account int,
in amount decimal)
begin
start transaction;
UPADATE accounts
SET balance=balance-account
WHERE account_id=from_account;
UPDATE accounts
SET balance=balance =account
WHERE account_id=account;
COMMIT:
end $$
delimiter ;
call transferMoney(1,2,5000);























 













