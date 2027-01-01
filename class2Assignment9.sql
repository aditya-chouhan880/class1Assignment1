create table accounts (
    account_no int primary key,
    holder_name varchar(50) not null,
    branch varchar(30),
    balance numeric(12,2) not null check (balance >= 0),
    account_type varchar(20) default 'Savings'
);

insert into accounts (account_no, holder_name, branch, balance, account_type)
values
(1001, 'aditya', 'bhopal', 10000, default),
(1002, 'rahul', 'indore', 15000, default),
(1003, 'vishal', 'ujjain', 20000, default),
(1004, 'karan', 'bhopal', 5000, default),
(1005, 'rajat', 'indore', 12000, 'Current');

update accounts
set balance = balance + 2500
where account_no = 1003
returning *;

update accounts
set balance = balance - 1000
where account_no = 1001
returning *;

update accounts
set branch = 'delhi',
    account_type = 'Current'
where account_no = 1002
returning *;

update accounts
set account_type = default
where account_no = 1005
returning *;

update accounts
set balance = balance - 7000
where account_no = 1004
returning *;

select * from accounts;