-- Trong database LibraryDB, tạo schema có tên library
create schema library;

-- Trong schema library, tạo bảng Books
create table library.Books(
	book_id serial primary key,
	title varchar(100) not null,
	author varchar(50) not null,
	published_year int,
	price numeric(10,2)
);

-- Xem tất cả các database
select datname from pg_database;

-- Xem tất cả các schema trong database
select schema_name from information_schema.schemata;

-- Xem cấu trúc bảng Books
select column_name, data_type, is_nullable
from information_schema.columns
where table_schema = 'library'
and table_name = 'Books';