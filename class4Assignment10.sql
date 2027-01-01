create table books (
    id serial primary key,
    title varchar(100),
    category varchar(50)
);

create table issues (
    id serial primary key,
    book_id int references books(id),
    issue_date date
);

insert into books (title, category) values
('physics basics', 'Science'),
('chemistry guide', 'Science'),
('history of india', 'History'),
('modern english', 'English'),
('world history', 'History'),
('biology basics', 'Science');

insert into issues (book_id, issue_date) values
(1, '2026-12-01'),
(1, '2026-12-05'),
(2, '2026-12-10'),
(3, '2026-12-12'),
(4, '2026-12-15'),
(6, '2026-12-20');

create view science_books as
select *
from books
where category = 'Science'
with check option;

insert into science_books (title, category)
values ('computer science', 'Science');

insert into science_books (title, category)
values ('indian history', 'History');

select * from science_books;

create materialized view book_issue_count as
select
    b.id as book_id,
    b.title,
    count(i.id) as issue_count
from books b
left join issues i
on b.id = i.book_id
group by b.id, b.title;

create unique index idx_book_issue_count
on book_issue_count (book_id);

select * from book_issue_count;

insert into issues (book_id, issue_date) values
(1, '2026-12-22'),
(1, '2026-12-24'),
(2, '2026-12-25'),
(3, '2026-12-26'),
(6, '2026-12-27');

refresh materialized view concurrently book_issue_count;

select * from book_issue_count
order by book_id;