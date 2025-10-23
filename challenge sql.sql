-- 1. Create a new database called Bookstore
CREATE DATABASE Bookstore;

-- 2. Switch to the Bookstore database
USE Bookstore;

-- 3. Create a table Authors
CREATE TABLE Authors (
    author_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    country VARCHAR(50)
);

-- 4. Create a table Books
CREATE TABLE Books (
    book_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    published_year INT,
    author_id INT,
    FOREIGN KEY (author_id) REFERENCES Authors(author_id)
);

-- 5. Show thebooksbooksauthorsname structure of both tables
DESCRIBE Authors;
DESCRIBE Books;

-- 6. Drop the Books table, then re-create it
DROP TABLE Books;

CREATE TABLE Books (
    book_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    published_year INT,
    author_id INT,
    FOREIGN KEY (author_id) REFERENCES Authors(author_id)
);

-- 7. Drop the entire Bookstore database, then re-create it and repeat steps
DROP DATABASE Bookstore;

-- Recreate database
CREATE DATABASE Bookstore;
USE Bookstore;

-- Recreate tables
CREATE TABLE Authors (
    author_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    country VARCHAR(50)
);

CREATE TABLE Books (
    book_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    published_year INT,
    author_id INT,
    FOREIGN KEY (author_id) REFERENCES Authors(author_id)
);
-- 1. Créer la base de données
CREATE DATABASE Bookstore;

-- 2. Utiliser la base
USE Bookstore;

-- 3. Créer la table Authors
CREATE TABLE Authors (
    author_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    country VARCHAR(50)
);

-- 4. Créer la table Books
CREATE TABLE Books (
    book_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    published_year INT,
    author_id INT,
    FOREIGN KEY (author_id) REFERENCES Authors(author_id)
);

-- 5. Insérer des données par défaut dans Authors
INSERT INTO Authors (name, country) VALUES
('J.K. Rowling', 'United Kingdom'),
('George R.R. Martin', 'United States'),
('Haruki Murakami', 'Japan'),
('Paulo Coelho', 'Brazil'),
('Stephen King', 'United States');

-- 6. Insérer des données par défaut dans Books
INSERT INTO Books (title, published_year, author_id) VALUES
('Harry Potter and the Philosopher\'s Stone', 1997, 1),
('Harry Potter and the Chamber of Secrets', 1998, 1),
('A Game of Thrones', 1996, 2),
('A Clash of Kings', 1998, 2),
('Kafka on the Shore', 2002, 3),
('Norwegian Wood', 1987, 3),
('The Alchemist', 1988, 4),
('Veronika Decides to Die', 1998, 4),
('The Shining', 1977, 5),
('It', 1986, 5);

-- 7. Vérifier le contenu des tables
SELECT * FROM Authors;
SELECT * FROM Books;
update books
set published_year=1989
where title="Norwegian Wood";
update authors
set country="United Kingdom"
where name="J.k Rowling";
USE Bookstore;

-- Join Authors and Books (title + author name + country)
SELECT b.title,
       a.name   AS author_name,
       a.country
FROM Books b
JOIN Authors a ON b.author_id = a.author_id
ORDER BY b.book_id;


-- Count how many books each author has written
SELECT a.name,
       COUNT(b.book_id) AS books_count
FROM Authors a
LEFT JOIN Books b ON a.author_id = b.author_id
GROUP BY a.author_id, a.name
ORDER BY books_count DESC, a.name;


-- Show only authors who have written more than 1 book
SELECT a.name,
       COUNT(b.book_id) AS books_count
FROM Authors a
JOIN Books b ON a.author_id = b.author_id
GROUP BY a.author_id, a.name
HAVING COUNT(b.book_id) > 1
ORDER BY books_count DESC, a.name;


--  Find the oldest published book
SELECT title, published_year
FROM Books
ORDER BY published_year ASC
LIMIT 1;


-- Calculate the average publication year of all books
SELECT ROUND(AVG(published_year), 1) AS avg_year
FROM Books;


-- Show how many authors per country
SELECT country,
       COUNT(*) AS authors_count
FROM Authors
GROUP BY country
ORDER BY authors_count DESC, country;








