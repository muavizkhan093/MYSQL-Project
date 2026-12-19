#CREATE
create database bankingdb;
use bankingdb;
show databases;
create table customers(
customer_id int primary key,
firstname varchar(20) not null,
lastname varchar(20) not null,
phonenumber int unique,
email varchar(100),
occupation varchar(50),
salary decimal(6,2));
desc Accounts;   #to describe a table
select *  from customers;
insert into customers(customer_id,firstname,lastname,phonenumber,email,salary)
values (11,"Muaviz","Khan",8286947914,"muaviz@gmail.com",2554.24);
insert into customers(customer_id,firstname,lastname,phonenumber,email,salary)
values (12,"Kajal","Pande",9999999999,"kajal@gmail.com",1246.00);
insert into customers(customer_id,firstname,lastname,phonenumber,email,salary)
values (14,"Rahul","Jain",1010101010,"rahul@gmail.com",6825.49);
insert into customers(customer_id,firstname,lastname,phonenumber,email,salary)
values(13,"Ram","Kumar",2323232323,"ram@gmail.com",36747358.00);
insert into customers(customer_id,firstname,lastname,phonenumber,email,salary)
values(15,"Maria","Sequera",1212121212,"maria@gmail.com",7743843.8);
insert into customers(customer_id,firstname,lastname,phonenumber,email,salary)
values(16,"Neha","Sharma",3434343434,"neha@gmail.com",833422.3);
insert into customers(customer_id,firstname,lastname,phonenumber,email,salary)
values(17,"Riyaz","Shaikh",6767676767,"riyaz@gmail.com",63463.83);
insert into customers(customer_id,firstname,lastname,phonenumber,email,salary)
values(18,"Ayesha","Ansari",1234567890,"ayesha@gmail.com",70000.84);
insert into customers(customer_id,firstname,lastname,phonenumber,email,salary)
values(19,"Rohan","Patil",2345678901,"rohan@gmail.com",40000.73);
insert into customers(customer_id,firstname,lastname,phonenumber,email,salary)
values(20,"Izan","Sayyed",7878787878,"izan@gamil.com",772744.948);
drop table customers; #to drop a table
#UPDATE
update customers set email="khanmuaviz@gamil.com" where firstname="Muaviz";
set sql_safe_updates=0;              #to display safe update
update customers set lastname="Shaikh" where phonenumber=8286947914;
update customers set lastname="khan" where customer_id=12;

#ALTER
#alter table customers add column creation_date date not null;
alter table customers drop column occupation;
alter table customers modify column salary decimal(7,2);
alter table customers modify column salary decimal(10,2);
alter table customers add column creation_date1 date;
select * from customers ;
update customers set creation_date1= "2024-06-11" where customer_id=1;
update customers set creation_date1= "2026-07-21" where customer_id= 11;
update customers set creation_date1= "2026-07-17" where customer_id= 12;
update customers set creation_date1= "2026-07-26" where customer_id=13;
update customers set creation_date1="2026-07-10" where customer_id=14;
update customers set creation_date1="2026-04-24" where customer_id=15;
update customers set creation_date1="2025-04-16" where customer_id=16;
update customers set creation_date1="2025-12-28" where customer_id=17;
update customers set creation_date1="2025-08-04" where customer_id=18;
update customers set creation_date1="2023-04-30" where customer_id=19;
update customers set creation_date1="2025-09-14" where customer_id=20;

create table accounts(
accountID int,
account_type varchar(50),
balance decimal(7,2),
customer_id int, foreign key(customer_id) references customers(customer_id));
alter table accounts add constraint fk_accounts foreign key(customer_id) references customers(customer_id);
insert into accounts(accountID,account_type,balance,customer_id)values
(227,"Saving",464.00,11),
(338,"Deposite",232.62,12),
(786,"Cash",28864.73,14),
(111,"Check",75389.2,13),
(2509,"Saving",4000.97,15),
(532,"Deposite",74433.84,16),
(634,"Saving",65276.2,17),
(243,"Cash",26634.83,18),
(999,"Check",6346.83,19),
(767,"Deposite",7225.36,20);
drop table accounts;
select*from accounts;
CREATE VIEW High_balance_account AS
SELECT
accountID,
account_Type,
balance,
customer_id
FROM accounts
WHERE balance > 30000;
desc accounts;

create table Transactions1(
TransactonID int,
Transaction_date date,
Accounts decimal(6,2),
customer_id int);
insert into Transactions1(TransactonID,Transaction_date,accounts,customer_id)values
(111,"2026-07-21",6553.1,1),
(222,"2026-07-26",729.93,11),
(333,"2026-07-17",9262.82,12),
(444,"2024-03-14",356.72,13),
(555,"2025-02-01",6226.63,14),
(666,"2023-07-10",2157.3,15);

select*from Transactions1;
drop table Transactions1;

create table Loans(
loan_id int,
loan_amount decimal(8,2),
loan_date Date);
select*from Loans;
insert  into Loans(loan_id,loan_amount,loan_date)values
(1,10000,"2013-02-18");

drop table accounts;
select * from customers;
desc customers;
alter table customers modify column phonenumber bigint unique;

#UPDATE
update customers set email="khanmuaviz@gamil.com" where firstname="Muaviz";
set sql_safe_updates=0;              #to display safe update
update customers set lastname="Shaikh" where phonenumber=8286947914;
update customers set lastname="khan" where customer_id=12;


#DELETE
delete from accounts where accountID = 11;
set sql_safe_updates = 0;
delete from accounts;
delete from customers where customer_id = 1 ;
#set sql_safe_updates = 0;

truncate table accounts;
select * from accounts;

#DQL
select*from customers;
select phonenumber from customers where customer_id = 11;
select firstname,phonenumber from customers where customer_id = 11;
select customer_id from customers where customer_id = 12;
select customer_id,salary from customers where customer_id = 12;
select customer_id from customers where customer_id = 14;
select customer_id,salary from customers where customer_id = 14;

select accountID,balance from accounts where balance > 100;
select max(balance) from accounts;
select min(balance) from accounts;
select count(balance) from accounts;
select sum(balance) from accounts;
select avg(balance) from accounts;
select balance from accounts order by balance;  #give default accending order.
select balance from accounts order by balance desc;
select balance from accounts order by balance desc limit 1;
select balance from accounts order by balance desc limit 1 offset 1;
select balance from accounts order by balance desc limit 1 offset 2;

#GROUP BY
select*from accounts;
select max(balance), account_type from accounts group by account_type;
select account_type from accounts group by account_type;
select distinct account_type from accounts;

select * from customers;
select email from customers where firstname like "s%";
select email from customers where firstname like "R%";
select firstname,email from customers where firstname like "R%";
select firstname,email from customers where firstname like "%R";
select firstname,email from customers where firstname like "_R";
select lastname,email from customers where firstname like "k%";
select phonenumber from customers where "14%";
select phonenumber from customers where phonenumber like "8%";


select lastname,phonenumber,email from customers where lastname like "%an%";
select lastname,phonenumber,email from customers where lastname like "_an%";
select lastname,phonenumber,email from customers where lastname like "__an%";
select firstname,phonenumber,email from customers where firstname like "%iz%";

#LOGICAL OPERATORS(and,or)
select * from customers;
select customer_id, firstname from customers where salary>1000;
select customer_id, firstname from customers where salary>1000 and creation_date1 > "2026-06-17";    
select customer_id, firstname from customers where salary>1000 or creation_date1 > "2026-07-17";
select customer_id,firstname from customers where salary>5000 and creation_date1 = "2026-07-21";

select accountID, balance from accounts where balance>5000;
select accountID, balance from accounts where balance>2000 and account_type>"current";
select account_type,customer_id, amount from acccounts where amount between 200 and 3000;

select*from Transactions1;

#group  by
select max(balance) as maximum_balance,account_type from accounts group by account_type;
select max(balance) as maximum_balance,account_type from accounts group by account_type where max(balance)>20000;
select max(balance) as maximum_balance,account_type from accounts group by account_type
 having max(balance)> 20000;
 
 select*from customers;
 update customers
 set firstname="Jayesh", email = " " where customer_id = 09;
 
 #ifnull (if data is)
 select firstname, ifnull(email,"not available")from customers;
  select firstname, ifnull(phonenumber,"not available")from customers;
  select firstname, ifnull(creation_date1,"not available") from customers;
  
 #inbuild funcation in sql
 select upper("pallavi");
 select upper(firstname),upper(lastname) from customers;
 select lower(firstname) from customers;
 select concat(firstname," ", lastname) from customers;
 select concat(firstname,lastname) from customers;
 select left(firstname,3) from customers;
 select right(firstname,3) from customers;
 select right(phonenumber,4) from customers;
 select concat(lower(firstname)," ",lastname) from customers;
 select concat(upper(firstname)," ",upper(lastname)) from customers;
 select concat(upper(firstname)," ",lower(lastname)) from customers;
 select upper(concat(firstname,lastname)) from customers;
select upper(concat(firstname," ",lastname)) from customers; 
select lower(concat(firstname,lastname)) from customers;
select lower(concat(firstname," ",lastname)) from customers;


#maths function
select 2+3,2-6,6*5,4/2,4%2; #remainder if we use even no. we get 0
select 2+3,2-6,6*5,4/2,9%2;
select * from accounts;
update accounts set balance = balance+30000 where accountID = 786;
set sql_safe_updates = 0;
update accounts set balance = balance-10000 where accountID = 786;
select accountID,account_type,balance, customer_id from accounts where accountID = 786;
select round(5776.7282,2), truncate(265526.6281,2);
select ceil(76763.8262),floor(76763.8262);
select power(2,3), sqrt(4),abs(-40);
select mod(7,2);
select now();

select current_date();
select sysdate();

 select*from customers;
 select year(creation_date1) from customers;
 select month(creation_date1) from customers;     # no. of months
 select monthname(creation_date1) from customers;    #name of the months
 select day(creation_date1) from customers;    # no. of day
 select dayname(creation_date1) from customers;  #name of the weeks
 select dayname(now());
 select hour(now());
 select minute(now());
 select second(now());
 
 #oldest customers
 select customer_id,datediff(now(), creation_date1) as duration from customers order by duration desc;
 select customer_id,datediff(now(), creation_date1) as duration from customers order by duration desc limit 1;
  select customer_id,datediff(now(), creation_date1) as duration from customers order by duration desc limit 2;
  
 #dateaddd
 select customer_id,date_add(creation_date1,interval 6 month) as half_year from customers;
 select customer_id,date_add(creation_date1,interval 1.6 year) as half_year from customers;
 
 #window functions OR inbuild funcations  
 #rank
 select *from accounts;
 select accountID, balance, rank() over (order by balance desc) as ranking from customers;
 select accountID,balance,account_type, rank() over
 (partition by account_type order by balance desc) as ranking from accounts;
 select accountID, balance, account_type, dense_rank() over (order by balance desc) ranking from accounts; # it gives next rank also if we have same numbers ranks
 select accountID,balance,account_type, percent_rank()
 over (order by balance desc) ranking from accounts;
 select accountID,balance,account_type, percent_rank()
 over (order by balance desc) ranking from accounts;
 select accountID,balance,account_type, row_number()
 over (order by balance desc) ranking from accounts;
 select accountID,balance, lead(balance) over (order by balance) as leading_balance from accounts;  # inside lead data should be enter
select accountID,balance, lag(balance) over (order by balance) as lagging_balance from accounts;
 
 #running total
 select accountID,balance, sum(balance) over (order by balance) as runningtotal_balance from accounts;
 
 #VVIP Concept Joins
select c.customer_id,c.firstname, a.accountID,a.balance from customers c join accounts a on     # inner join or else join
c.customer_id = a.customer_id;
select c.customer_id,c.firstname,a.accountID,a.balance from customers c left join accounts a on
c.customer_id = a.customer_id;
select c.customer_id,c.firstname,a.accountID,a.balance from customers c right join accounts a on
c.customer_id = a.customer_id;

select c.customer_id,c.firstname,c.lastname,t.transactonID,t.Transaction_date,t.Accounts 
from customers c join Transaction1 t on c.customers_id = t.customers_id;
#select c.customer_id,c.firstname,c.lastname,t.transactonID,t.Transaction_date,t.Accounts 
#from customers c left join Transaction1 t on c.customers_id = t.customers_id;
#select c.customer_id,c.firstname,c.lastname,t.transactonID,t.Transaction_date,t.Accounts 
#from customers c righht join Transaction1 t on c.customers_id = t.customers_id;

#full outer joins;
select c.customer_id,c.firstname,a.accountID,a.balance from customers c left join accounts a on
c.customer_id = a.customer_id
union
select c.customer_id,c.firstname,a.accountID,a.balance from customers c right join accounts a on
c.customer_id = a.customer_id;

#cross Join
select c.customer_id,c.firstname,t.TransactonID,t.Transaction_date from customers c cross join Transactions1 t;
select c.customer_id,c.firstname,t.TransactonID,t.Transaction_date from customers c cross join Transactions1 t on c.customer_id = t.customer_id;

 #self join
 #subquery
 #accounts details of customers who have balance more than 50000
 select*from accounts where balance>50000;
 
 #accounts details of customers who have balance more than average
 select*from accounts where balance>(select avg(balance) from accounts);
 
 #customers and accounts details of customers who have balance more than average
 select c.*,a.accountID,a.balance from customers c join accounts a on c.customer_id = a.customer_id
 where balance>(select avg(balance) from accounts);
 
 #transaction details of transactions where amount is more than average amount
 select*from Transactions1 where Accounts>(select avg(Accounts) from Transactions1);
 
 select	*from customers where customer_id in 
 (select customer_id from accounts where balance>
 (select avg(balance) from accounts)); 
 
 (select customer_id from accounts where balance>
 (select avg(balance) from accounts));
 
 #conditions commands
 select if(balance>20000,"Maintained","Not Maintained") from accounts;
 select if(balance>20000,"Maintained","Not Maintained") as maintance from accounts;
 select balance,if(balance>20000,"Maintained","Not Maintained") as maintance from accounts;
  
  select*from loans;
  select loan_id, loan_amount,
  case
	when loan_amount>50000 then "premium loan amount"
    when loan_amount>20000 then "standard loan amount"
    else "average loan amount"
    end
    as loan_type from loans;
    
    
#index
create index idx_first_name on customers(firstname);

#view
create view view_1 as select balance from accounts order by balance desc;
select *from view_1;

#sntax of pbi
#select gender,average( salary ) as average salary from hr_table  group by gender;





