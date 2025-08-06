-- 1) Retrieve all books in the "Fiction" genre:

SELECT 
    book_id, title
FROM
    books
WHERE
    genre = 'Fiction';
    
    

-- 2) Find books published after the year 1950:

SELECT 
    book_id, title
FROM
    books
WHERE
    Published_Year > 1950;
    
    
    
-- 3) List all customers from the Canada:

SELECT DISTINCT
    customer_id, name
FROM
    customers
WHERE
    country = 'Canada';


-- 4) Show orders placed in November 2023:
SELECT 
    order_id
FROM
    orders
WHERE
    YEAR(Order_Date) = 2023
        AND MONTH(order_date) = 11;
        
        

-- 5) Retrieve the total stock of books available:

SELECT 
    book_id, SUM(stock)
FROM
    books
GROUP BY book_id;
select sum(stock)as Total_stock from books;



-- 6) Find the details of the most expensive book:

SELECT 
    book_id, title, price
FROM
    books
ORDER BY price DESC
LIMIT 1;



-- 7) Show all customers who ordered more than 1 quantity of a book:

SELECT 
    c.customer_id, c.name, SUM(o.quantity) AS total_quantity
FROM
    customers c
        JOIN
    orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id , c.name
HAVING SUM(o.quantity) > 1;



-- 8) Retrieve all orders where the total amount exceeds $20:

SELECT 
    o.order_id, SUM(b.price * o.quantity) AS total_amount
FROM
    books AS b
        JOIN
    orders AS o ON o.Book_ID = b.Book_ID
GROUP BY o.order_id
HAVING SUM(b.price * o.quantity) > 20;



-- 9) List all genres available in the Books table:

SELECT DISTINCT
    genre
FROM
    books;



-- 10) Find the book with the lowest stock:

SELECT 
    book_id, title
FROM
    books
ORDER BY stock
LIMIT 1;



-- 11) Calculate the total revenue generated from all orders:

SELECT 
    SUM(b.price * o.quantity) AS total_revenue
FROM
    orders o
        JOIN
    books b ON b.book_id = o.book_id;


-- Advance Questions : 

-- 1) Retrieve the total number of books sold for each genre:

SELECT 
    b.genre, SUM(o.quantity) AS total_order
FROM
    orders AS o
        JOIN
    books AS b ON b.book_id = o.Book_ID
GROUP BY b.genre;



-- 2) Find the average price of books in the "Fantasy" genre:

SELECT 
    genre, AVG(price)
FROM
    books
WHERE
    genre = 'Fantasy'
GROUP BY genre;


-- 3) List customers who have placed at least 2 orders:

SELECT 
    c.customer_id, COUNT(o.order_id) AS total_orders
FROM
    customers AS c
        JOIN
    orders AS o ON c.customer_id = o.customer_id
GROUP BY c.customer_id
HAVING COUNT(o.order_id) >= 2;



-- 4) Find the most frequently ordered book:

WITH book_order_counts AS (
    SELECT 
        b.book_id,
        b.title,
        SUM(o.quantity) AS total_ordered
    FROM orders o
    JOIN books b ON o.book_id = b.book_id
    GROUP BY b.book_id, b.title
)
SELECT *
FROM book_order_counts
ORDER BY total_ordered DESC
LIMIT 1;



-- 5) Show the top 3 most expensive books of 'Fantasy' Genre :

SELECT 
    book_id, title, genre, price
FROM
    books
WHERE
    genre = 'Fantasy'
ORDER BY price DESC
LIMIT 3;



-- 6) Retrieve the total quantity of books sold by each author:

SELECT 
    b.author, SUM(o.quantity) AS total_quantity
FROM
    books AS b
        JOIN
    orders AS o ON o.book_id = b.book_id
GROUP BY b.author;



-- 7) List the cities where customers who spent over $30 are located:

SELECT 
    city
FROM
    (SELECT 
        c.country,
            c.city,
            c.customer_id,
            SUM(b.price * o.quantity) AS total_spent
    FROM
        orders AS o
    JOIN customers AS c ON c.customer_id = o.customer_id
    JOIN books AS b ON b.Book_ID = o.book_id
    GROUP BY c.country , c.city , c.customer_id) AS spent
WHERE
    total_spent > 30;



-- 8) Find the customer who spent the most on orders:

WITH customer_spending AS (
    SELECT 
        c.customer_id,
        c.name,
        SUM(b.price * o.quantity) AS total_spent
    FROM orders o
    JOIN customers c ON o.customer_id = c.customer_id
    JOIN books b ON o.book_id = b.book_id
    GROUP BY c.customer_id, c.name
)
SELECT *
FROM customer_spending
ORDER BY total_spent DESC
LIMIT 1;



-- 9) Calculate the stock remaining after fulfilling all orders:

WITH total_ordered_per_book AS (
    SELECT 
        o.book_id,
        SUM(o.quantity) AS total_ordered
    FROM orders o
    GROUP BY o.book_id
)
SELECT 
    b.book_id,
    b.title,
    b.stock,
    COALESCE(t.total_ordered, 0) AS total_ordered,
    b.stock - COALESCE(t.total_ordered, 0) AS stock_left
FROM books b
LEFT JOIN total_ordered_per_book t ON b.book_id = t.book_id;




