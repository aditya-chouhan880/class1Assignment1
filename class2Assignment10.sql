create table carts (
    cart_id int primary key,
    customer varchar(50) not null,
    created_on date default current_date
);

create table cart_items (
    item_id serial primary key,
    cart_id int,
    product varchar(50),
    qty int,
    foreign key (cart_id)
    references carts(cart_id)
    on delete cascade
);

insert into carts (cart_id, customer)
values
(1, 'aditya'),
(2, 'rahul'),
(3, 'vishal');


insert into cart_items (cart_id, product, qty)
values
(1, 'laptop', 1),
(1, 'mouse', 2),
(1, 'keyboard', 1),
(2, 'mobile', 1),
(2, 'charger', 2),
(2, 'earphones', 1),
(3, 'watch', 1),
(3, 'headphones', 2);

delete from cart_items
where item_id = 2
returning *;

delete from carts
where cart_id = 2
returning *;

select * from cart_items;

delete from carts
where cart_id = 99
returning *;

select * from cart_items;