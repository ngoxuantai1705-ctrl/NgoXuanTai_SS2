DROP DATABASE IF EXISTS LibraryManagement;
CREATE DATABASE LibraryManagement;
USE LibraryManagement;

-- thao tac 1
CREATE TABLE BOOKS (
    book_id CHAR(5) PRIMARY KEY,
    book_name VARCHAR(200) NOT NULL,
    quantity INT CHECK (Quantity >= 0),
    rental_price DECIMAL(10, 2) DEFAULT 5000.00
);

-- thao tac 2
create table borrrow_book(
borrow_book_id int auto_increment,
book_id char(5) not null,
borrow_book_date date default (current_date()),
primary key(borrow_book_id),
foreign key(book_id) references book(book_id)

);
