drop table if exists tour_partners;
drop table if exists tour_guides;
drop table if exists tour_excursions;
drop table if exists tour_hotels;
drop table if exists bookings;
drop table if exists partners;
drop table if exists guides;
drop table if exists excursions;
drop table if exists hotels;
drop table if exists tours;
drop table if exists clients;

create table if not exists clients (
    client_id serial primary key,
    first_name varchar(50) not null,
    last_name varchar(50),
    email varchar(100) unique,
    phone varchar(20)
);

create table if not exists tours (
    tour_id serial primary key,
    title varchar(100) not null,
    duration_days int not null check (duration_days > 0),
    price numeric(10,2) not null check (price >= 0)
);

create table if not exists hotels (
    hotel_id serial primary key,
    name varchar(100) not null,
    city varchar(50) not null,
    country varchar(50) not null
);

create table if not exists excursions (
    excursion_id serial primary key,
    title varchar(100) not null,
    duration_hours numeric(5,2) not null check (duration_hours > 0),
    price numeric(10,2) not null check (price >= 0)
);

create table guides (
    guide_id serial primary key,
    first_name varchar(50) not null,
    last_name varchar(50) not null,
    manager_id int,
    foreign key (manager_id) references guides(guide_id) on delete set null
);

create table if not exists partners (
    partner_id serial primary key,
    name varchar(100) not null,
    country varchar(50) not null
);

create table if not exists bookings (
    booking_id serial primary key,
    client_id int not null references clients(client_id),
    tour_id int not null references tours(tour_id),
    num_travelers int not null check (num_travelers > 0),
    total_price numeric(10,2) not null check (total_price >= 0),
    booking_date date not null default current_date
);

create table if not exists tour_hotels (
    tour_id int not null references tours(tour_id),
    hotel_id int not null references hotels(hotel_id),
    primary key (tour_id, hotel_id)
);

create table if not exists tour_excursions (
    tour_id int not null references tours(tour_id),
    excursion_id int not null references excursions(excursion_id),
    primary key (tour_id, excursion_id)
);

create table if not exists tour_guides (
    tour_id int not null references tours(tour_id),
    guide_id int not null references guides(guide_id),
    primary key (tour_id, guide_id)
);

create table if not exists tour_partners (
    tour_id int not null references tours(tour_id),
    partner_id int not null references partners(partner_id),
    primary key (tour_id, partner_id)
);
