--Tao db
create database CompanyDB;

--Tao schema
create schema employees;
set search_path to employees;

--Tao bang products
create table employees (
    id serial primary key ,
    full_name varchar(50),
    department varchar(30),
    position varchar(30),
    salary int,
    bonus int,
    join_year int
);

--Chen du lieu vao bang products
insert into employees(full_name, department, position, salary, bonus, join_year)
values ('Nguyễn Văn Huy', 'IT', 'Developer', 18000000, 1000000, 2021),
       ('Trần Thị Mai', 'HR', 'Recruiter', 12000000, null, 2020),
       ('Lê Quốc Trung', 'IT', 'Tester', 15000000, 800000, 2023),
       ('Nguyễn Văn Huy', 'IT', 'Developer', 18000000, 1000000, 2021),
       ('Phạm Ngọc Hân', 'Finance', 'Accountant', 14000000, null, 2019),
       ('Bùi Thị Lan', 'HR', 'HR Manager', 20000000, 3000000, 2018),
       ('Đặng Hữu Tài', 'IT', 'Developer', 17000000, null, 2022);

-- 1. Chuẩn hóa dữ liệu:
-- a.Xóa các bản ghi trùng nhau hoàn toàn về tên, phòng ban và vị trí
delete from employees where id not in (
    select min(id) from employees group by full_name, department, position
    );

-- 2. Cập nhật lương thưởng:
-- a. Tăng 10% lương cho những nhân viên làm trong phòng IT có mức lương dưới 18,000,000
update employees set salary = salary * 1.1 where department = 'IT' and salary < 18000000;

-- b. Với nhân viên có bonus IS NULL, đặt giá trị bonus = 500000
update employees set bonus = 500000 where bonus is null;

-- 3. Truy vấn:
-- a. Hiển thị danh sách nhân viên thuộc phòng IT hoặc HR, gia nhập sau năm 2020, và có tổng thu nhập (salary + bonus) lớn hơn 15,000,000
select * from employees where department in ('IT', 'HR') and join_year > 2020 and salary + bonus > 15000000;

-- b. Chỉ lấy 3 nhân viên đầu tiên sau khi sắp xếp giảm dần theo tổng thu nhập
select * from employees order by (salary + bonus) desc limit 3;

-- 4. Truy vấn theo mẫu tên:
-- a. Tìm tất cả nhân viên có tên bắt đầu bằng “Nguyễn” hoặc kết thúc bằng “Hân”
select * from employees where full_name like 'Nguyễn%' or full_name like '%Hân';

-- 5. Truy vấn đặc biệt:
-- a. Liệt kê các phòng ban duy nhất có ít nhất một nhân viên có bonus IS NOT NULL
select distinct department from employees where bonus is not null;

-- 6. Khoảng thời gian làm việc:
-- a. Hiển thị nhân viên gia nhập trong khoảng từ 2019 đến 2022 (BETWEEN)
select * from employees where join_year between 2019 and 2022;