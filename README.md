# 📚 Bookstore SQL Analysis Project

This project showcases a set of **SQL queries** used to perform data analysis on a fictional **bookstore database**. It includes beginner-level queries (filters, joins, aggregations) and more advanced use-cases using **Common Table Expressions (CTEs)**.

---

## 🗂️ Dataset Overview

This project assumes a relational schema with the following tables:

- `books` — Information about books including title, author, genre, price, stock, etc.
- `customers` — Customer information including name, country, and city.
- `orders` — Each order placed, with references to `book_id` and `customer_id` and quantity ordered.

---

## 📊 Analysis Performed

### 🔹 **Basic Queries**

1. Retrieve all books in the "Fiction" genre
2. Find books published after 1950
3. List all customers from Canada
4. Show orders placed in November 2023
5. Retrieve total stock of books (overall + per book)
6. Find the most expensive book
7. Show customers who ordered more than 1 quantity of a book
8. Orders where total amount exceeds $20
9. List all genres available
10. Find the book with the lowest stock
11. Calculate total revenue from all orders

---

### 🔸 **Advanced Queries (with CTEs & aggregations)**

1. Total books sold per genre  
2. Average price of books in "Fantasy" genre  
3. Customers who placed at least 2 orders  
4. Most frequently ordered book  
5. Top 3 most expensive books in "Fantasy"  
6. Total quantity of books sold per author  
7. Cities where customers spent over $30  
8. Customer who spent the most overall  
9. Remaining stock per book after fulfilling orders  

---

## ⚙️ Technologies Used

- SQL (ANSI Standard, MySQL flavor)
- CTEs (Common Table Expressions)
- Aggregations, Joins, Grouping, Filtering
- Subqueries and Nested Selects

---

## 🚀 Getting Started

If you'd like to recreate this locally:

1. Clone the repository  
2. Set up a local database with the provided schema and sample data  
3. Run the queries in `queries.sql` using any SQL client or MySQL terminal



## 🙌 Acknowledgements

This project was created as part of a personal SQL learning journey and is ideal for practicing analytics tasks using clean, real-world-inspired data.

---

## ✨ Author

**GRACY TRIYAR**  
Feel free to connect with me on [LinkedIn](https://www.linkedin.com) or reach out for collaboration!

