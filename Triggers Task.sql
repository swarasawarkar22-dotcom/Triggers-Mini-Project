--------------------------------------------------------------
TASK-1 : ZOMATO ORDERS
--------------------------------------------------------------

CREATE TABLE zomato_orders (
    order_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    food_item VARCHAR(50),
    quantity INT
);

CREATE TABLE restaurant_orders (
    order_id INT PRIMARY KEY REFERENCES zomato_orders(order_id),
    customer_name VARCHAR(50),
    food_item VARCHAR(50),
    quantity INT
);

--Insert function and trigger

create or replace function INSERTT()
returns TRIGGER as $$
begin
insert into restaurant_orders
values(
NEW.order_id,
NEW.customer_name,
NEW.food_item,
NEW.quantity
);
RETURN NEW;
end;
$$ language PLPGSQL

create trigger INSERT_ORD
after insert on zomato_orders
for each row
execute function INSERTT()

insert into zomato_orders values(1, 'Swara', 'Pizza', 2),(2, 'Jeeny', 'Pasta', 3),(3, 'Kartik', 'Burger', 5)

select * from zomato_orders
select * from restaurant_orders

-- Update funtion and trigger

CREATE TABLE zomato_orders_up (
    order_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    food_item VARCHAR(50),
    quantity INT
);

CREATE TABLE restaurant_orders_up (
    order_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    food_item VARCHAR(50),
    quantity INT
);
insert into zomato_orders_up values(1, 'Swara', 'Pizza', 2),(2, 'Jeeny', 'Pasta', 3),(3, 'Kartik', 'Burger', 5)
insert into restaurant_orders_up values(1, 'Swara', 'Pizza', 2),(2, 'Jeeny', 'Pasta', 3),(3, 'Kartik', 'Burger', 5)

create or replace function UPDATEE()
returns trigger as $$
begin
UPDATE restaurant_orders_up
set 
customer_name = NEW.customer_name,
food_item = NEW.food_item,
quantity = NEW.quantity
where order_id = NEW.order_id;
RETURN NEW;
end;
$$ LANGUAGE PLPGSQL

create trigger UPDATE_ORD
after update on zomato_orders_up
for each row
execute function UPDATEE()

update zomato_orders_up
set food_item= 'Pani Puri'
where order_id= 2

select * from zomato_orders_up
select * from restaurant_orders_up

-- Delete function and trigger

CREATE TABLE zomato_orders1 (
    order_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    food_item VARCHAR(50),
    quantity INT
);

CREATE TABLE restaurant_orders1 (
    order_id INT PRIMARY KEY ,
    customer_name VARCHAR(50),
    food_item VARCHAR(50),
    quantity INT
);

insert into zomato_orders1 values(1, 'Swara', 'Pizza', 2),(2, 'Jeeny', 'Pasta', 3),(3, 'Kartik', 'Burger', 5)
insert into restaurant_orders1 values(1, 'Swara', 'Pizza', 2),(2, 'Jeeny', 'Pasta', 3),(3, 'Kartik', 'Burger', 5)

create or replace function DELETEE()
returns trigger as $$
begin
delete from restaurant_orders1
      where order_id = OLD.order_id;
RETURN OLD;
end;
$$ language PLPGSQL

create trigger DELETE_ORD
after delete on zomato_orders1
for each row
execute function DELETEE()

DELETE FROM zomato_orders1
WHERE order_id = 3;

select * from zomato_orders1
select * from restaurant_orders1

***************************************************************************************
--------------------------------------------------------------
TASK-2 : OLA BOOKINGS
--------------------------------------------------------------

--INSERT function and trigger

create table Ola_bookings (
ride_id int primary key,
customer_name varchar,
pickup_location varchar,
drop_location varchar
)

create table Driver_bookings (
ride_id int primary key,
customer_name varchar,
pickup_location varchar,
drop_location varchar
)

create or replace function INSERT_RIDE()
returns trigger as $$
begin 
insert into Driver_bookings values (
 NEW.ride_id,
 NEW.customer_name,
 NEW.pickup_location,
 NEW.drop_location
);
RETURN NEW;
end;
$$ language PLPGSQL

create trigger INSERT_OLD
after insert on Ola_bookings
for each row
execute function INSERT_RIDE()

insert INTO ola_bookings values(1,'Swara','Nagpur','Pune'),(2,'Jeeny','Pune','Mumbai')

select * from ola_bookings
select * from Driver_bookings

--UPDATE function and trigger

create table Ola_update (
ride_id int primary key,
customer_name varchar,
pickup_location varchar,
drop_location varchar
)

create table Driver_update (
ride_id int primary key,
customer_name varchar,
pickup_location varchar,
drop_location varchar
)

INSERT INTO ola_update
VALUES (2, 'Rahul', 'Delhi', 'Noida');

INSERT INTO driver_update
VALUES (2, 'Rahul', 'Delhi', 'Noida');

create or replace function UPDATE_RIDE()
returns trigger as $$
begin 
update driver_update set
   customer_name = NEW.customer_name,
    pickup_location = NEW.pickup_location,
    drop_location = NEW.drop_location
    WHERE ride_id = NEW.ride_id;
RETURN NEW;
end;
$$ language PLPGSQL

create trigger UPDATE_OLD
after insert on Ola_bookings
for each row
execute function UPDATE_RIDE()

update ola_update
set drop_location = 'PUNE' where ride_id=2

select * from ola_update
select * from Driver_update

--DELETE function and trigger

create table Ola_delete (
ride_id int primary key,
customer_name varchar,
pickup_location varchar,
drop_location varchar
)

create table Driver_delete (
ride_id int primary key,
customer_name varchar,
pickup_location varchar,
drop_location varchar
)

INSERT INTO ola_delete
VALUES (3, 'Aman', 'Chennai', 'Bangalore');

INSERT INTO driver_delete
VALUES (3, 'Aman', 'Chennai', 'Bangalore');

create or replace function DELETE_RIDE()
returns trigger as $$
begin 
delete from driver_delete
WHERE ride_id = OLD.ride_id;
RETURN OLD;
end;
$$ language PLPGSQL

create trigger DELETE_OLD
after insert on Ola_delete
for each row
execute function DELETE_RIDE()

delete from ola_delete where ride_id=3

select * from ola_delete
select * from Driver_delete



