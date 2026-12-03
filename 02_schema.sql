
-- insert data
insert into worker (first_name,last_name,salary,joining_date)
values('Monika','Arora',100000,'2014-02-20 09:00:00'),
('Niharika','Verma',80000,'2014-06-11 09:00:00'),
('Vishal','Singhal',300000,'2014-02-20 09:00:00'),
('Amitabh','Singh',500000,'2014-02-20 09:00:00'),
('Vivek','Bhati',500000,'2014-06-11 09:00:00'),
('Vipul','Diwan',200000,'2014-06-11 09:00:00'),
('Satish','Kumar',75000,'2014-01-20 09:00:00'),
('Geetika','Chauhan',90000,'2014-04-11 09:00:00');

insert into title (worker_ref_id,worker_title,affected_from)
values(1,'Manager','2016-02-20'),
(2,'Executive','2016-06-11'),
(8,'Executive','2016-06-11'),
(5,'Manager','2016-06-11'),
(4,'Asst. Manager','2016-06-11'),
(7,'Executive','2016-06-11'),
(6,'Lead','2016-06-11'),
(3,'Lead','2016-06-11');

insert into bonus(worker_ref_id,bonus_date,bonus_amount)
values(1,'2016-02-20',5000),
(3,'2016-06-11',3000),
(4,'2016-02-20',4000),
(2,'2016-02-20',4500),
(6,'2016-06-11',3500);

insert into location(worker_location_id,location,address)
values('L1','HO','JL. ASIA TENGAH NO.19'),
('L2','HO 2','JL. ASIA TIMUR NO.22'),
('L3','CABANG 1','JL. AFRIKA NO.17'),
('L4','CABANG 2','JL. AFRIKA NO. 99');

insert into department (department_id,name)
values('D1','HRD'),
('D2','GA'),
('D3','ADMIN'),
('D4','FINANCE'),
('D5','ACCOUNTING');

insert into mapping (worker_mapping_id,depart_id,location_id,worker_id)
values('M1','D1','L1',1),
('M2','D2','L1',2),
('M3','D3','L3',3),
('M4','D4','L4',4),
('M5','D5','L4',5),
('M6','D2','L1',6),
('M7','D1','L1',7),
('M8','D5','L4',8);

