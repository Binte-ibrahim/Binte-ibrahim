CREATE DATABASE library_db;

CREATE TABLE books (
    book_id SERIAL PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    author VARCHAR(100) NOT NULL,
    year_published INTEGER,
    isAvailable BOOLEAN,
    price NUMERIC(10, 2),
    publication VARCHAR(100)
);

INSERT INTO books (title, author, year_published, isAvailable, price, publication) VALUES
('The Great Gatsby', 'F. Scott Fitzgerald', 1925, TRUE, 450.50, 'Classic Press'),
('1984', 'George Orwell', 1949, TRUE, 350.00, 'XYZ Publications'),
('To Kill a Mockingbird', 'Harper Lee', 1960, FALSE, 550.75, 'ABC Books'),
('The Hobbit', 'J.R.R. Tolkien', 1937, TRUE, 650.00, 'Fantasy House'),
('Harry Potter and the Philosopher''s Stone', 'J.K. Rowling', 1997, TRUE, 750.00, 'XYZ Publications'),
('The Da Vinci Code', 'Dan Brown', 2003, TRUE, 400.25, 'Mystery Press'),
('The Alchemist', 'Paulo Coelho', 1988, FALSE, 300.00, 'ABC Books'),
('The Catcher in the Rye', 'J.D. Salinger', 1951, TRUE, 350.50, 'Classic Press'),
('The Lord of the Rings', 'J.R.R. Tolkien', 1954, TRUE, 850.00, 'Fantasy House'),
('Pride and Prejudice', 'Jane Austen', 1813, FALSE, 250.00, 'Classic Press'),
('The Hunger Games', 'Suzanne Collins', 2008, TRUE, 500.00, 'XYZ Publications'),
('The Girl with the Dragon Tattoo', 'Stieg Larsson', 2005, TRUE, 450.00, 'Mystery Press'),
('Gone Girl', 'Gillian Flynn', 2012, FALSE, 400.00, 'XYZ Publications'),
('The Silent Patient', 'Alex Michaelides', 2019, TRUE, 550.00, 'ABC Books'),
('Educated', 'Tara Westover', 2018, TRUE, 350.00, 'Memoir Press');

SELECT * FROM books

-- Query 1: Select all books published after 2000
SELECT * FROM books WHERE year_published > 2000 ORDER BY year_published;

-- Query 2: Select books with price less than 599.00, ordered by price descending
SELECT * FROM books WHERE price < 599.00 ORDER BY price DESC;

-- Query 3: Select the top 3 most expensive books
SELECT * FROM books ORDER BY price DESC LIMIT 3;

-- Query 4: Select 2 books, skipping the first 2, ordered by year_published descending
SELECT * FROM books ORDER BY year_published DESC OFFSET 2 LIMIT 2;

-- Query 5: Select all books of the publication 'XYZ Publications' ordered by title
SELECT * FROM books WHERE publication = 'XYZ Publications' ORDER BY title;
