--Imagine you're working for a library and you're tasked with generating a report on the borrowing habits of patrons. You have two tables in your database: Books and Borrowers.
--Write an SQL to display the name of each borrower along with a comma-separated list of the books they have borrowed in alphabetical order, display the output in ascending order of Borrower Name?

CREATE OR REPLACE TABLE books (
 book_id INT,
 book_name VARCHAR(255),
 genre VARCHAR(100)
);
CREATE OR REPLACE TABLE borrowers (
 borrowers_id INT,
 borrowers_name VARCHAR(255),
 book_id INT
);
INSERT INTO books (book_id, book_name, genre) VALUES
(1, '1984', 'Dystopian'),
(2, 'To Kill a Mockingbird', 'Fiction'),
(3, 'The Great Gatsby', 'Classic'),
(4, 'Pride and Prejudice', 'Romance');
INSERT INTO borrowers (borrowers_id, borrowers_name, book_id) VALUES
(1, 'Alice Johnson', 1),
(2, 'Bob Smith', 2),
(3, 'Alice Johnson', 3),
(4, 'Charles Brown', 1),
(5, 'Alice Johnson', 4);
SELECT * FROM books;
SELECT * FROM borrowers;

SELECT
    br.borrowers_name,
    LISTAGG(bk.book_name,',')WITHIN GROUP(ORDER BY bk.book_name) AS borrowed_books
FROM borrowers br JOIN books bk ON br.book_id=bk.book_id
GROUP BY br.borrowers_name
ORDER BY br.borrowers_name;


