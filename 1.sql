create table if not exists salesman(
salesman_id text primary key,
name text,
city text,
commission text
);
insert into salesman('salesman_id','name','city','commission')values
('5001','James Hoog','New York','0.15'),
('5002','Nail Knite','Paris','0.13'),
('5005','Pit Alex','London','0.11'),
('5006','Mc Lyon','Paris','0.14'),
('5007','Paul Adam','Rome','0.13'),
('5003','Lauson Hen','San Jose','0.12');
select * from salesman;
create table if not exists customer(
customer_id text,
customer_name text primary key,
city text,
grade text,
salesman_id text);
insert into customer('customer_id','customer_name','city','grade','salesman_id')values
('3002','nick rimando','New York','100','5001'),

('3007','brad davis','New York','200','5001'),

('3005','graham zusi','California','200','5002'),

('3008','julian green','London','300','5002'),

('3004','fabian johnson','Paris','300','5006'),

('3009','geoff cameron','Berlin','100','5003'),

('3003','jozy altidor','Moscow','200','5007'),

('3001','brad guzan','London','','5005');
select * from customer;

create table if not exists orders(
order_number text primary key,
purchase_amount text,
order_date text,
customer_id text,
salesman text);
insert into orders('order_number','purchase_amount','order_date','customer_id','salesman')values
('70001','150.5','2012-10-05','3005','5002'),

('70009','270.65','2012-09-10','3001','5001'),

('70002','65.26','2012-10-05','3002','5003'),

('70004','110.5','2012-08-17','3009','5007'),

('70007','948.5','2012-09-10','3005','5005'),

('70005','2400.6','2012-07-27','3007','5006');
select * from orders;

select orders.order_number,
customer.customer_name from orders join customer on orders.customer_id = customer.customer_id;

select customer.customer_name , salesman.name , salesman.city from customer join salesman on customer.city = salesman.city;

select customer.customer_name , salesman.name from salesman join customer on salesman.salesman_id = customer.salesman_id;

select orders.order_number,customer.customer_name,orders.customer_id,orders.salesman from orders 
join customer on orders.customer_id = customer.customer_id
join salesman on orders.salesman = salesman.salesman_id
where customer.city <> salesman.city;