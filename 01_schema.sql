-- SQL Practice: HR Database (MySQL)

drop database if exists technical_query;

create database technical_query;

use technical_query;

-- buat table
create table worker(
worker_id int auto_increment primary key,
first_name varchar(15) not null,
last_name varchar(15) not null,
salary int not null,
joining_date datetime not null
);


create table title(
worker_ref_id int,
foreign key(worker_ref_id) references worker(worker_id),
worker_title varchar(15),
affected_from datetime not null
);

create table bonus(
worker_bonus_id int auto_increment primary key,
worker_ref_id int,
foreign key (worker_ref_id) references worker(worker_id),
bonus_date datetime not null,
bonus_amount int not null
);

create table location(
worker_location_id varchar(15) primary key,
location varchar(15) not null,
address TEXT not null
);

create table department(
department_id VARCHAR(15) primary key,
name VARCHAR(15) not null
);

create table mapping(
worker_mapping_id VARCHAR(15) primary key,
depart_id VARCHAR(15),
foreign key (depart_id) references department(department_id),
location_id varchar(15),
foreign key (location_id) references location(worker_location_id),
worker_id int,
foreign key (worker_id) references worker(worker_id)
);
