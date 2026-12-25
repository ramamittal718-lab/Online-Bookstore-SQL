-- Create Database
CREATE DATABASE OnlineBookstore;
use OnlineBookStore;
-- Create Tables
DROP TABLE IF EXISTS Books;
CREATE TABLE Books (
    Book_ID SERIAL PRIMARY KEY,
    Title VARCHAR(100),
    Author VARCHAR(100),
    Genre VARCHAR(50),
    Published_Year INT,
    Price NUMERIC(10, 2),
    Stock INT
);
DROP TABLE IF EXISTS customers;
CREATE TABLE Customers (
    Customer_ID SERIAL PRIMARY KEY,
    Name VARCHAR(100),
    Email VARCHAR(100),
    Phone VARCHAR(15),
    City VARCHAR(50),
    Country VARCHAR(150)
);
DROP TABLE IF EXISTS orders;
CREATE TABLE Orders (
    Order_ID SERIAL PRIMARY KEY,
    Customer_ID INT REFERENCES Customers(Customer_ID),
    Book_ID INT REFERENCES Books(Book_ID),
    Order_Date DATE,
    Quantity INT,
    Total_Amount NUMERIC(10, 2)
);
select * from books;
select * from customers;
select * from orders;

-- BASIC QUESTIONS-- 

-- 1) Retrieve all books in the "Fiction" genre:
select * from books where genre="fiction";

-- 2) Find books published after the year 1950:
select * from books where published_year>1950;

-- 3) List all customers from the Canada:
select * from customers where country="canada";

-- 4) Show orders placed in November 2023:
select * from orders where order_date between '2023-11-1' and '2023-11-30';

-- 5) Retrieve the total stock of books available:
select sum(stock) as total_stock from books;

-- 6) Find the details of the most expensive book:
select * from  books order by price desc limit 1;

-- 7) Show all customers who ordered more than 1 quantity of a book:

-- 8) Retrieve all orders where the total amount exceeds $20:
select * from orders where total_amount>20;

-- 9) List all genres available in the Books table:
select genre from books;

-- 10) Find the book with the lowest stock:
select min(stock) from books;

-- 11) Calculate the total revenue generated from all orders:
select sum(total_amount) as total_profit from orders;

-- ADVANCED QUESTIONS--

-- 12) Find the average price of books in the "Fantasy" genre:
select avg(price) as average_price from books where genre='fantasy';

-- 13) Show the top 3 most expensive books of 'Fantasy' Genre :
select * from books where genre='fantasy' order by genre desc limit 3;

-- 14) Categorize books based on price: below $15 -> budget, $15-$30 -> moderate and above $30 -> premium
select book_id,title,price,
   case
      when price>30 then 'Premium'
      when price >=15 and price<=30 then 'Moderate'
      else 'Below'
   end as price_category
from books;

-- 15) Categorixe books based on stock: stock below 10 -> low stock, stock between 10 and 50 -> medium stock, above 50 -> high stock
 select book_id,title,stock,
  case 
      when stock < 10 then 'Low stock'
      when stock >=10 and stock<=50 then 'Medium stock'
      else 'High stock'
  end as stock_category
from books;
select * from books;

-- 16) Create a view displaying books with price above $30:
create view displaying_booksprice as 
select * from books
where price> 30;

-- For seeing the view that created: 
select * from displaying_booksprice;

-- 17) Give each book a number according to its price,highest first:
select book_id,title,price,
row_number() over (order by price desc) as row_num
from books;

-- 18) Assign row numbers to books according to their published year:
select book_id,title,published_year,
row_number() over (order by published_year desc) as row_num
from books;

-- 19) Find the difference between each book's price and the average book price using a window function:
select book_id,title,price,
price-avg(price) over() as difference 
from books; 

-- 20) Find the percentage of total revenue contributed by each order:
select order_id,total_amount,
(total_amount * 100.0 / sum(total_amount) over ()) as 
revenue_percentage
from orders;