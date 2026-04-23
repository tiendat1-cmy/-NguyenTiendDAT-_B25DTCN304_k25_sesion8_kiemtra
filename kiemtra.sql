create database CompanyDB;
use CompanyDB;

create table Department(
	dept_id int primary key auto_increment not null,
    dept_name varchar(100) not null,
    location varchar(100)
);

create table Employee(
	emp_id int primary key auto_increment not null,
    emp_name varchar(100) not null,
    gender int default  1,
    birth_date date,
    salary decimal(10,2),
    dept_id int,
    foreign key (dept_id) references Department(dept_id) on update cascade
);

create table Project (
	project_id int primary key auto_increment not null,
    project_name varchar(150) not null,
    emp_id int,
    start_date date default (current_date),
    end_date date,
    foreign key (emp_id) references Employee(emp_id)
);

alter table Employee
add email varchar(100) unique;

-- sửa dữ liệu 
alter table Project 
modify project_name varchar(200);


insert into Department (dept_name,location) values
('IT','Ha Noi'),
('HR','HCM'),
('Marketing','Da Nang');


insert into Employee (emp_name, gender, birth_date, salary, dept_id, email) values
('Nguyen Van A', 1, '1990-01-15', 1500, 1, 'a@gmail.com'),
('Tran Thi B', 0, '1995-05-20', 1200, 1, 'b@gmail.com'),
('Le Minh C', 1, '1988-10-10', 2000, 2, 'c@gmail.com'),
('Pham Thi D', 0, '1992-12-05', 1800, 3, 'd@gmail.com');


insert into Project (project_name, emp_id, start_date, end_date) values
('Website Redesign', 1, '2024-01-01', '2024-06-01'),
('Recruitment System', 3, '2024-02-01', '2024-08-01'),
('Marketing Campaign', 4, '2024-03-01', NULL);


update Employee
set salary = salary + 200
where dept_id = 1;

update Project 
set end_date = '2024-12-31'
where end_date is NULL;


delete from Project 
where start_date < '2024-02-01';

select emp_name, email, 
	case when gender = 1 then 'Nam'
		else 'Nữ'
        end as 'giới tính'
from Employee;


select 
	upper(emp_name) as emp_name_upper,
    year(curdate()) - year(birth_date) as age
from Employee;


select c.emp_name, c.salary , p.dept_name 
from Employee c
inner join  Department p
on c.dept_id = p.dept_id;

select * from Employee
order by salary desc 
limit 2;

select p.dept_name, count(c.emp_id) as total_emp
from Employee c
join  Department p on c.dept_id = p.dept_id
group by p.dept_id
having count(c.emp_id) >= 2;

-- tìm nhân viên có mức lương cao hơn mức lương trung bình
select * from Employee
where salary > ( select avg(salary) from Employee );


-- nhân viên tham gia ít nhất 1 dự án 
select * from  Employee
where emp_id in (select distinct emp_id from Project where emp_id is not null );
-- nhân viên có mức lương cao nhất phòng ban 
select * from Employee c
where salary = (select max(salary) from Employee where dept_id = c.dept_id);





