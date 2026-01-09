-- Trong database, tạo schema university
create schema university;

-- Trong schema, tạo 2 bảng Students và Courses
create table university.Students(
	student_id serial primary key,
	first_name varchar(50) not null,
	last_name varchar(50) not null,
	birth_date date,
	email varchar(50) not null unique
);

create table university.Courses(
	course_id serial primary key,
	course_name varchar(100) not null,
	credits int
);

-- Tạo bảng phụ Enrollments
create table university.Enrollments(
	enrollment_id serial primary key,
	student_id int references university.students(student_id),
	course_id int references university.courses(course_id),
	enroll_date date
);

-- Xem tất cả các database
select datname from pg_database;

-- Xem tất cả các schema trong database
select schema_name from information_schema.schemata;

-- Xem cấu trúc bảng Students, Courses, Enrollments
select column_name, data_type, is_nullable
from information_schema.columns
where table_schema = 'university'
and table_name = 'students';

select column_name, data_type, is_nullable
from information_schema.columns
where table_schema = 'university'
and table_name = 'courses';

select column_name, data_type, is_nullable
from information_schema.columns
where table_schema = 'university'
and table_name = 'enrollments';



