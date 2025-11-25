-- car rental service database schema

drop table if exists rental_cars;
drop table if exists payments;
drop table if exists rentals;
drop table if exists cars;
drop table if exists employees;
drop table if exists branches;
drop table if exists customers;

create table if not exists customers (
    customer_id serial primary key,
    first_name varchar(50) not null,
    last_name varchar(50),
    email varchar(100) unique,
    phone varchar(20),
    driver_license varchar(50) not null unique
);

create table if not exists branches (
    branch_id serial primary key,
    name varchar(100) not null,
    city varchar(50) not null,
    address varchar(150)
);

create table if not exists employees (
    employee_id serial primary key,
    first_name varchar(50) not null,
    last_name varchar(50),
    position varchar(50) not null default 'staff',
    branch_id int not null references branches(branch_id),
    manager_id int references employees(employee_id)
);

create table if not exists cars (
    car_id serial primary key,
    model varchar(50) not null,
    registration_number varchar(20) not null unique,
    category varchar(20),
    status varchar(20) check (status in ('available','rented','maintenance')),
    branch_id int not null references branches(branch_id)
);

create table if not exists rentals (
    rental_id serial primary key,
    customer_id int not null references customers(customer_id),
    employee_id int references employees(employee_id),
    start_date date not null,
    return_date date
);

create table if not exists rental_cars (
    rental_id int not null references rentals(rental_id),
    car_id int not null references cars(car_id),
    assignment_date date,
	primary key (rental_id, car_id)
);

create table if not exists payments (
    payment_id serial primary key,
    rental_id int not null references rentals(rental_id),
    payment_date date,
    amount decimal(10,2),
    payment_method varchar(50)
);