drop database if exists hackathon;
create database hackathon;
use hackathon;

create table Department (
	dept_id varchar(5) primary key not null,
    dept_name varchar(100) not null unique ,
    location varchar(100) not null,
    manager_name varchar(50) not null
    

);

create table Employee(
	emp_id varchar(5) primary key not null,
    emp_name varchar(100) not null,
    dob date not null,
    email varchar(100) unique not null,
    phone varchar(15) unique not null ,
    dept_id varchar(5) not null ,
    
    
    constraint fk_dept
    foreign key (dept_id)
    references Department(dept_id)
);


create table Project (
	project_id  varchar(5) primary key not null,
	project_name varchar(100) not null unique ,
    start_date date not null ,
    end_date date not null,
    budget decimal(10,2) not null

);




create table Assignment (
	assignment_id int primary key auto_increment not null,
    emp_id varchar(5) not null,
    project_id varchar(5) not null,
    role varchar(20) not null,
    hourse_worked int not null,
    
    constraint fk_emp
    foreign key(emp_id)
    references Employee(emp_id),
    
    constraint fk_pro
    foreign key(project_id)
    references Project(project_id)
);






insert into Department(dept_id,dept_name,location,manager_name) values 
("D01", "IT", "Floor 5", "nguyen van an "),
("D02", "HR", "Floor 2", "tran thi binh "),
("D03", "Sales", "Floor 1", "le van cuong"),
("D04", "Maketing", "Floor 3", "pham thi duong"),
("D05", "Finance", "Floor 4", "hoang van tu");

insert into Employee(emp_id,emp_name,dob,email,phone,dept_id) values 
("E001", "Nguyen van tuan", "1990-01-011", "tuan@gmail.com", "0901234567", "D01"),
("E002", "tran thi lan", "1995-05-05", "lan@gmail.com", "0902345678", "D02"),
("E003", "le minh khoi", "1992-10-10", "khoi@gmail.com", "0903456789", "D01"),
("E004", "pham hoan nam", "1998-12-12", "nam@gmail.com", "0904567890", "D03"),
("E005", "vu minh ha", "1996-07-07", "ha@gmail.com", "0905678901", "D01");


insert into Project(project_id,project_name,start_date,end_date,budget) values 
("P001", "Website Redesign", "2025-01-01", "2025-06-01", 50000.00),
("P002", "Mobile App Dev", "2025-02-01", "2025-08-01", 80000.00),
("P003", "HR System", "2025-03-01", "2025-09-01", 30000.00),
("P004", "Maketing Campaign", "2025-04-01", "2025-05-01", 10000.00),
("P005", "AL Research", "2025-05-01", "2025-12-01", 100000.00);


insert into Assignment(assignment_id,emp_id,project_id,role,hourse_worked) values 
(1,"E001", "P001", "Developer", 150),
(2,"E002", "P002", "Tester", 100),
(3,"E003", "P003", "Tech lead", 200),
(4,"E004", "P004", "Data Scientist", 180),
(5,"E005", "P005", "Content creator", 50);

-- Lacccc
-- truy vấn cơ bản 

-- 3
update Department
set location="Floor 10"
where dept_id="D01";
select*from Department;

-- 4
update Project 
set budget = budget *1.1  
where project_id="P005" ;
select * from Project;

-- 5
set sql_safe_updates=0;
delete from Assignment 
where hourse_worked=0 or role = "Intern";
select *from  Assignment;

-- 6
select  emp_id, emp_name, email from Employee 
where dept_id ="D01";

-- 7
select project_name, start_date, end_date, budget from Project
where project_name  like "%System%";

-- 6
select project_id,project_name, budget from Project 
order by budget desc;

-- 9
select *from Employee 
order by dob desc 
limit 3;

-- 10
select project_id, project_name from Project 
limit 3 offset 1;


-- truy vaan nang caooo
-- 11
select  a.assignment_id,e.emp_name, p.project_name, role from Assignment a 
join Employee e on a.emp_id=e.emp_id join Project p on a.project_id=p.project_id
where a.hourse_worked>100;

-- 12
select d.dept_id, d.dept_name, e.emp_name from Department d left join Employee e on d.dept_id=e.dept_id ;

-- 13
select project_name, (date(end_date) - date(start_date)) as total_hourse from Project ;

-- 14 
select d.dept_name, count(e.emp_id) as Employee_count from Employee e join Department d on e.dept_id = d.dept_id
group by d.dept_name;

-- 15
select e.emp_name , e.email  from Employee e join Assignment a on e.emp_id =a.emp_id 
join Department d on e.dept_id= d.dept_id 
join Project p on a.project_id=p.project_id
where p.budget > 50000.00;

-- 16 
select e.emp_name , role from Employee e join Assignment a on e.emp_id =a.emp_id 
join Department d on e.dept_id= d.dept_id 
join Project p on a.project_id=p.project_id
where d.dept_name="IT" and p.project_name="Website Redesign";

-- 17
select e.emp_id,e.emp_name ,d.dept_name, p.project_name role from Employee e join Assignment a on e.emp_id =a.emp_id 
join Department d on e.dept_id= d.dept_id 
join Project p on a.project_id=p.project_id;

select hour(dob) from Employee;
