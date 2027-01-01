create table items (
    item_id serial primary key,
    item_name varchar(80),
    brand varchar(30),
    price numeric(10,2),
    added_on date,
    sku varchar(10)
);

insert into items (item_name, brand, price, added_on, sku)
values
('smartphone galaxy s24', 'Samsung', 25000, '2025-01-15', 'MB-201'),
('iphone 15', 'Apple', 55000, '2025-02-10', 'AP-102'),
('oneplus phone 12', 'OnePlus', 28000, '2025-03-20', 'OP-203'),
('redmi phone note 13', 'Xiaomi', 18000, '2025-04-05', 'XI-204'),
('samsung galaxy a15', 'Samsung', 15000, '2025-05-12', 'MB-205'),
('iphone 14', 'Apple', 45000, '2025-06-18', 'AP-206'),
('oneplus nord ce', 'OnePlus', 22000, '2025-07-22', 'OP-207'),
('realme smartphone', 'Realme', 12000, '2025-08-14', 'RE-208'),
('samsung smart tv', 'Samsung', 30000, '2024-09-10', 'MB-209'),
('redmi phone 12', 'Xiaomi', 11000, '2025-10-25', 'XI-210'),
('apple ipad', 'Apple', 35000, '2024-11-15', 'AP-211'),
('realme phone c55', 'Realme', 14000, '2025-12-20', 'RE-212');

select * from items;

select * from items
where brand in ('Samsung', 'Apple', 'OnePlus');

select * from items
where price between 10000 and 30000;

select * from items
where added_on between '2025-01-01' and '2025-12-31';

select * from items
where item_name ilike '%phone%';

select * from items
where sku like 'MB%';

select * from items
where sku like '__-2__';

select * from items
where brand not in ('Samsung', 'Apple', 'OnePlus');