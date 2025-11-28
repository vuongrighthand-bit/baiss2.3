CREATE DATABASE SalesDB;
create schema sale;
set search_path to sale;
create table Customer(
                         Customer_id serial primary key ,
                         fist_name varchar(50) not null ,
                         last_name varchar(50) not null ,
                         email text not null unique ,
                         phone char (10)
);
create table Products(
    Product_id     serial primary key ,
    Product_name   varchar(100) not null ,
    price          real not null ,
    stock_quantity int not null
);
create table Orders(
    Order_id serial primary key ,
    foreign key (Customer_id) references Customer(Customer_id) ,
    Order_date date not null,
    Customer_id int not null

);

create table OrderItems(
    Order_item_id serial PRIMARY KEY ,
    Order_id int not null ,
    Product_id int not null ,
    quantity int ,
    foreign key (Order_id) references Orders(Order_id) ,
    foreign key (Product_id) references Products(Product_id)
);
