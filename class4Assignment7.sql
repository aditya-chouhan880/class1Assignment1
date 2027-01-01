CREATE TABLE books (
    id SERIAL PRIMARY KEY,
    title VARCHAR(100),
    author VARCHAR(100),
    isbn VARCHAR(20),
    category VARCHAR(50)
);

INSERT INTO books (title, author, isbn, category)
VALUES
('the alchemist', 'paulo coelho', 'isbn101', 'fiction'),
('wings of fire', 'a.p.j. abdul kalam', 'isbn102', 'biography'),
('rich dad poor dad', 'robert kiyosaki', 'isbn103', 'finance'),
('the power of habit', 'charles duhigg', 'isbn104', 'self help'),
('ikigai', 'hector garcia', 'isbn105', 'self help');

CREATE INDEX idx_books_author
ON books(author);

CREATE UNIQUE INDEX idx_books_isbn
ON books(isbn);

INSERT INTO books (title, author, isbn, category)
VALUES ('duplicate book', 'unknown author', 'isbn101', 'fiction');

CREATE INDEX idx_books_category
ON books(category);

SELECT indexname, indexdef
FROM pg_indexes
WHERE tablename = 'books';

DROP INDEX idx_books_category;

SELECT indexname, indexdef
FROM pg_indexes
WHERE tablename = 'books';