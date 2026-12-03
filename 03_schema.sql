-- soal 1 
/* Write An SQL Query To Print Details For Workers With The First Name As “Vipul” And “Satish” 
From Worker Table. */   

select * from worker
where first_name in ('Vipul','Satish');

-- soal 2
-- Write An SQL Query To Determine The Highest Salary From A Table

select max(salary) as gaji_tertinggi from worker;

-- soal 3
-- Write An SQL Query To Fetch The List Of Employees With The Same Salary

select *
from worker
where salary in
(select salary
from worker
group by salary 
having count(*) > 1);

-- soal 4
-- Write An SQL Query To Print Details Of The Workers Who Are Also Managers

select w.worker_id ,CONCAT(w.first_name,' ',w.last_name) as full_name,t.worker_title ,w.salary, w.joining_date  
from worker w join title t on w.worker_id = t.worker_ref_id
where t.worker_title = 'Manager';

-- soal 5
/* Write An SQL Query To Print Details Of The Workers Whose SALARY Lies Between 100000 And 
 500000 */

select w.worker_id ,concat(w.first_name ,' ',w.last_name ) as full_name,t.worker_title ,w.salary , w.joining_date 
from worker w join title t on w.worker_id = t.worker_ref_id 
where salary between 100000 and 500000
order by salary desc;

-- soal 6
-- Show the names of employees and positions that do not get bonuses. 

select CONCAT(w.first_name,' ',w.last_name) as full_name, t.worker_title 
from worker w join title t on w.worker_id =t.worker_ref_id 
left join bonus b on b.worker_ref_id =t.worker_ref_id 
where b.worker_bonus_id is null;

-- soal 7
/* Show the names of employees working at the HO with their addresses and the total salary 
earned by those who start working in June. */

select CONCAT(w.first_name ,' ', w.last_name) as full_name, l.location , l.address, w.salary * TIMESTAMPDIFF(month, w.joining_date ,CURDATE()) as total_gaji
from worker w join mapping m on w.worker_id = m.worker_id 
join location l on l.worker_location_id = m.location_id 
where l.location = 'HO' and MONTH(w.joining_date) = 6;

-- soal 8
-- Show total workers at each location

select l.location ,count(m.worker_id ) as total_pekerja
from location l left join mapping m on l.worker_location_id = m.location_id
group by l.location ;

-- soal 9
/* Added an employee with the name Sarju Widarto Sahid by joining on July 1 2016 who worked as 
Lead Admin who worked at HO 2 with a salary of 100000 */

insert into worker (first_name ,last_name ,salary, joining_date )
values ('Sarju Widarto','Sahid',100000,'2016-07-01 09:00:00');

set @new_id=LAST_INSERT_ID();

insert into title (worker_ref_id ,worker_title, affected_from)
values (@new_id ,'Lead','2016-07-01');


insert into mapping (worker_mapping_id,depart_id,location_id,worker_id)
values('M9','D3','L2',@new_id );

-- soal 10
-- Show the total employees along with the total salary in each Department 

select  d.name , sum(w.salary ) as total_gaji,count(m.worker_id ) as total_karyawan 
from worker w join mapping m on w.worker_id = m.worker_id
join department d on d.department_id = m.depart_id 
group by d.name  ;