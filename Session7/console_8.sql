create schema ex1;

create table ex1.book(
    book_id serial primary key ,
    title varchar(255),
    author varchar(100),
    genre varchar(50),
    price decimal(10,2),
    description text,
    create_at timestamp default current_timestamp
);
INSERT INTO ex1.book (title, author, genre) VALUES
    ('Harry Potter and the Sorcerer''s Stone', 'J.K. Rowling', 'Fantasy'),
    ('Harry Potter and the Chamber of Secrets', 'J.K. Rowling', 'Fantasy'),
    ('Harry Potter and the Prisoner of Azkaban', 'J.K. Rowling', 'Fantasy'),
    ('Harry Potter and the Goblet of Fire', 'J.K. Rowling', 'Fantasy'),
    ('Harry Potter and the Order of the Phoenix', 'J.K. Rowling', 'Fantasy'),

    ('The Hobbit', 'J.R.R. Tolkien', 'Fantasy'),
    ('The Lord of the Rings', 'J.R.R. Tolkien', 'Fantasy'),

    ('A Game of Thrones', 'George R.R. Martin', 'Fantasy'),

    ('Sherlock Holmes', 'Arthur Conan Doyle', 'Detective'),
    ('The Da Vinci Code', 'Dan Brown', 'Thriller'),

    ('Clean Code', 'Robert C. Martin', 'Programming'),
    ('The Pragmatic Programmer', 'Andrew Hunt', 'Programming');

--1 & 2 & 3a
EXPLAIN ANALYZE
select *
from ex1.book
where author ilike '%Rowling%';
create extension if not exists pg_trgm;
create index idx_gin_author on ex1.book using gin(author gin_trgm_ops);
EXPLAIN ANALYZE
select *
from ex1.book
where genre = 'Fantasy';

create index idx_book_genre on ex1.book(genre);

--3b
create index idx_book_title on ex1.book using gin (to_tsvector('english',title));
select *
from ex1.book
where to_tsvector('english', title) @@ to_tsquery('harry');

--4.
cluster ex1.book using idx_book_genre;

EXPLAIN ANALYZE
select *
from ex1.book
where genre = 'Fantasy';