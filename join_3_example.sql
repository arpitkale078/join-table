CREATE TABLE authors (
    author_id TEXT PRIMARY KEY,
    author_name VARCHAR NOT NULL
);

INSERT INTO authors (author_id, author_name)
VALUES
('A1','Chetan Bhagat'),
('A2','J.K. Rowling'),
('A3','George R.R. Martin');


select * from authors

drop table authors


CREATE TABLE books (
    book_id SERIAL PRIMARY KEY,
    title VARCHAR NOT NULL,
    price INT,
    author_id TEXT REFERENCES authors(author_id)
);

INSERT INTO books (title, price, author_id)
VALUES
('Five Point Someone', 300, 'A1'),
('Harry Potter', 500, 'A2'),
('Game of Thrones', 600, 'A3'),
('2 States', 250, 'A1'),
('The Casual Vacancy', 450, 'A2')

select * from books

drop table books

SELECT b.title, b.price, a.author_name
FROM books b
JOIN authors a ON b.author_id = a.author_id;


