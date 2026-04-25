DROP DATABASE IF EXISTS btth;
CREATE DATABASE btth;
USE btth;

CREATE TABLE authors(
id INT AUTO_INCREMENT PRIMARY KEY,
 full_name VARCHAR(50) NOT NULL,
  birth_year YEAR NOT NULL , 
  nationality VARCHAR(50) NOT NULL
);

CREATE TABLE books (
    id INT AUTO_INCREMENT PRIMARY KEY,	
    book_name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    author_id INT,
    price DECIMAL(10, 2) NOT NULL DEFAULT 0, 
    publish_year INT,
    CONSTRAINT link_book_author FOREIGN KEY (author_id) REFERENCES authors(id),
    CONSTRAINT check_book_price CHECK (price >= 0)
);
CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE, 
    phone VARCHAR(15) NOT NULL UNIQUE,  
    registration_date DATE DEFAULT (CURRENT_DATE) 
);