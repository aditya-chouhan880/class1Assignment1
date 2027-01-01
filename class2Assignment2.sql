create table restaurants(
restaurant_id int primary key,
restaurant_name varchar(50),
city varchar(30)
)

create table delivery_agents(
agent_id int primary key,
agent_name varchar(50),
phone varchar(15)
);

create table deliveries(
delivery_id int primary key,
restaurant_id int,
agent_id int,
delivery_date date,
foreign key(restaurant_id) references restaurants(restaurant_id)
ON DELETE CASCADE,  
FOREIGN KEY (agent_id) REFERENCES delivery_agents(agent_id)
);


create table ratings(
rating_id int primary key,
restaurant_id int,
stars int

);

ALTER TABLE ratings
ADD CONSTRAINT fk_ratings_restaurant
FOREIGN KEY (restaurant_id)
REFERENCES restaurants(restaurant_id);


SELECT conrelid::regclass AS table_name, conname, contype FROM pg_constraint WHERE conrelid IN ('deliveries'::regclass, 'ratings'::regclass, 'restaurants'::regclass);

