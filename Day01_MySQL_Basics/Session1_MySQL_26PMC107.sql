
/*
--------------------------------------------------
Course       : MySQL Practical
Session      : Day 01 - MySQL Basics
Topic        : Library Database Creation(Individual assignment)
Purpose      : Creates a library database with BOOK and MEMBER tables using constraints.
Author       : Ajay M Mathew
Date         : 06-12-2026
--------------------------------------------------

Constraints used:

BOOK TABLE:
1. PRIMARY KEY
2. AUTO_INCREMENT
3. NOT NULL
4. UNIQUE
5. CHECK

MEMBER TABLE:
1. PRIMARY KEY
2. AUTO_INCREMENT
3. NOT NULL
4. UNIQUE
5. DEFAULT
6. CHECK
--------------------------------------------------
*/

-- Step 1: Create the database

CREATE DATABASE IF NOT EXISTS library_db;

-- Step 2: Select the database

USE library_db;

-- Step 3: Create BOOK table

CREATE TABLE book
(
    book_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(100) NOT NULL,
    isbn VARCHAR(20) UNIQUE,
    price DECIMAL(10,2) CHECK (price > 0),
    publication_year INT CHECK (publication_year >= 1900)
);

-- Step 4: Create MEMBER table

CREATE TABLE member
(
    member_id INT PRIMARY KEY AUTO_INCREMENT,
    member_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    membership_type VARCHAR(30) DEFAULT 'Regular',
    age INT CHECK (age >= 18)
);

-- Step 5: Display all tables

SHOW TABLES;

-- Step 6: Display BOOK table structure

DESCRIBE book;

-- Step 7: Display MEMBER table structure

DESCRIBE member;
