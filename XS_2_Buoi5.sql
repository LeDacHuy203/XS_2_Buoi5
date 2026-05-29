CREATE DATABASE XS_2_Buoi5;
CREATE SCHEMA session5;
-- =========================================
-- CREATE TABLE: departments
-- =========================================
CREATE TABLE departments
(
    dept_id   SERIAL PRIMARY KEY,
    dept_name VARCHAR(100)
);

-- =========================================
-- CREATE TABLE: employees
-- =========================================
CREATE TABLE employees
(
    emp_id    SERIAL PRIMARY KEY,
    emp_name  VARCHAR(100),
    dept_id   INT REFERENCES departments (dept_id),
    salary    NUMERIC(10, 2),
    hire_date DATE
);

-- =========================================
-- CREATE TABLE: projects
-- =========================================
CREATE TABLE projects
(
    project_id   SERIAL PRIMARY KEY,
    project_name VARCHAR(100),
    dept_id      INT REFERENCES departments (dept_id)
);

-- =========================================
-- INSERT DATA: departments
-- =========================================
INSERT INTO departments (dept_name)
VALUES ('Cong nghe thong tin'),
       ('Ke toan'),
       ('Marketing'),
       ('Nhan su');

-- =========================================
-- INSERT DATA: employees
-- =========================================
INSERT INTO employees (emp_name, dept_id, salary, hire_date)
VALUES ('Nguyen Van A', 1, 18000000, '2023-01-10'),
       ('Tran Thi B', 1, 22000000, '2022-05-15'),
       ('Le Van C', 2, 14000000, '2021-03-20'),
       ('Pham Thi D', 2, 16000000, '2020-11-01'),
       ('Hoang Van E', 3, 17000000, '2024-02-12'),
       ('Do Thi F', 3, 12000000, '2023-07-08'),
       ('Nguyen Van G', 4, 13000000, '2022-09-25');

-- =========================================
-- INSERT DATA: projects
-- =========================================
INSERT INTO projects (project_name, dept_id)
VALUES ('Website Ban Hang', 1),
       ('He thong Ke toan', 2),
       ('Chien dich Quang Cao', 3),
       ('Quan ly Nhan Su', 4);

-- 1.ALIAS:
-- Hiển thị danh sách nhân viên gồm: Tên nhân viên, Phòng ban, Lương
-- dùng bí danh bảng ngắn' (employees as e,departments as d).
SELECT e.emp_name  as "Tên nhân viên",
       d.dept_name as "Phòng ban",
       e.salary    as "Lương"
FROM employees e
         JOIN departments d on e.dept_id = d.dept_id;
-- 2.Aggregate Functions:
-- Tính:
-- Tổng quỹ lương toàn công ty
-- Mức lương trung bình
-- Lương cao nhất, thấp nhất
-- Số nhân viên
SELECT sum(e.salary) as "Tổng quỹ lương toàn công ty",
       avg(e.salary) as "Mức lương trung bình",
       max(e.salary) as "Lương cao nhất",
       min(e.salary) as "Lương thấp nhất",
       count(e.emp_id)
FROM employees e
;
-- 3.GROUP BY / HAVING:
-- Tính mức lương trung bình của từng phòng ban
-- chỉ hiển thị những phòng ban có lương trung bình > 15.000.000
SELECT d.dept_name,
       avg(e.salary) as "Mức Lương Trung Bình"
FROM employees e
         JOIN departments d on e.dept_id = d.dept_id
GROUP BY d.dept_id;
-- 4.JOIN:
-- Liệt kê danh sách dự án (project) cùng với phòng ban phụ trách và nhân viên thuộc phòng ban đó
SELECT p.project_name,
       d.dept_name,
       e.emp_name
FROM projects p
         JOIN departments d on d.dept_id = p.dept_id
         JOIN employees e on d.dept_id = e.dept_id;
-- 5.Subquery:
-- Tìm nhân viên có lương cao nhất trong mỗi phòng ban
-- Gợi ý: Subquery lồng trong WHERE salary IN (SELECT MAX(...))

SELECT e.emp_name,
       d.dept_name
FROM employees e
         JOIN departments d
              ON e.dept_id = d.dept_id
WHERE salary IN (SELECT max(e.salary)
                 FROM employees e
                          JOIN departments d on d.dept_id = e.dept_id
                 GROUP BY d.dept_id)
;

