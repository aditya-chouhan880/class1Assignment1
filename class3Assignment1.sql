create table books (
    book_id serial primary key,
    title varchar(100),
    author varchar(60),
    subject varchar(30),
    price numeric(8,2),
    published_on date,
    issued_to varchar(50)
);


insert into books (title, author, subject, price, published_on, issued_to)
values
('java programming', 'james gosling', 'computer science', 450.00, '2022-05-10', 'rahul'),
('python basics', 'guido van rossum', 'computer science', 250.00, '2021-03-15', null),
('database management', 'ramesh sharma', 'computer science', 350.00, '2019-07-20', 'aditya'),
('english grammar', 'wren martin', 'english', 180.00, '2018-06-12', null),
('advanced mathematics', 'r.d. sharma', 'mathematics', 500.00, '2023-01-15', 'vishal'),
('linear algebra', 'gilbert strang', 'mathematics', 280.00, '2020-08-25', null),
('web development', 'jon duckett', 'computer science', 290.00, '2022-11-05', 'karan'),
('hindi literature', 'premchand', 'literature', 150.00, '2017-04-10', null),
('data structures', 'mark allen weiss', 'computer science', 400.00, '2021-09-18', 'rajat'),
('modern english', 's.k. verma', 'english', 220.00, '2024-02-20', null);


select * from books
where subject = 'computer science';


select title, price from books
where price < 300;


select title, author from books
where published_on > '2020-01-01';


select title from books
where subject != 'mathematics';


select title from books
where issued_to is null;


select title, issued_to from books
where issued_to is not null;


update books
set issued_to = null
where book_id = 1;


select * from books
where book_id = 1;