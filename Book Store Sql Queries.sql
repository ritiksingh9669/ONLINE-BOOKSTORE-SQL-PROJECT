create database onlinebookstore;
-- customer table me customer id primary key banai 
alter table customers
add primary key (Customer_ID);
-- book table me book id primary key banai 
alter table books
add primary key (Book_ID);
-- foreign key banai phele primary key hona chaiye jb jakr hi foreign key banti he 
alter table orders
add constraint fk_customers
foreign key (Customer_ID) references customers(Customer_ID);
-- foreign key banai
alter table orders
add constraint fk_books
foreign key (Book_ID) references books(Book_ID);


-- 1 Retrieve all books that belong to the Fiction genre.
select * from books
where Genre = 'Fiction';

-- 2 Find books that were published after 1950.
select*from books
where Published_Year > '1950';

-- 3 Get all customers who are from Canada.
select*from customers
where Country = 'Canada';

-- 4 Retrieve orders placed between 1 Nov 2023 and 31 Nov 2023.
select*from orders
where Order_Date between '2023-11-01' and '2023-11-31';

-- 5 Calculate the total stock of all books available.
select sum(Stock) as Total_Stock
from books;

-- 6 Find the most expensive book.
select*from books
order by Price desc
limit 1 ;

-- 7 Retrieve orders where quantity is greater than 1.
select*from orders
where Quantity>1;

-- 8 Get orders where total amount is greater than 20.
select*from orders
where Total_Amount>20;

-- 9 List all unique genres available in the books table.
select Genre from books
group by Genre;
-- method 2
select distinct Genre from books;

-- 10 Find the book with the lowest stock.
select*from books
order by Stock asc
limit 1;

-- 11  Calculate the total revenue generated from all orders.
select sum(Total_Amount) as Total_Revenue
from orders;

-- 12 Find the total number of books sold per genre.
select b.Genre ,sum(o.Quantity) as Total_Book_Sold
from books b 
join orders o on b.Book_ID=o.Book_ID
group by Genre;

-- 13 Calculate the average price of Fantasy books.
select Genre,avg(Price) as Average_Price from books
where Genre = 'Fantasy';

-- 14 Identify customers who have placed at least 2 orders.
select c.Name,o.Customer_ID,Count(o.Order_Id) from orders o
join customers c on o.Customer_ID=c.Customer_ID
group by o.Customer_ID
Having count(o.Order_ID) >=2;

-- 15 Find the most frequently ordered books.
select Book_ID,count(Order_ID)
from orders
group by Book_Id 
order by count(Order_ID) desc;

-- 16 Retrieve the top 3 most expensive Fantasy books.
select Author,Genre,Price from books
where Genre ='Fantasy'
order by Price desc
limit 3;

-- 17 Find the total number of books sold by each author.
select b.Author,sum(o.Quantity) as Total_Book_Sold
from books b
join orders o on b.Book_ID = o.Book_ID
group by b.Author;

-- 18 List cities where customers have made orders above 30 amount.
 select  distinct c.City,o.Total_Amount
 from customers c
 join orders o on c.Customer_ID=o.Customer_ID
where o.Total_Amount > 30;

-- 19 Identify the customer who spent the most money.
select c.Name, sum(o.Total_Amount) as Amount
from customers c 
join orders o on c.Customer_ID=o.Customer_ID
group by c.Name
order by Amount desc
limit 1 ;

-- 20 Calculate the remaining stock after fulfilling orders.
select b.Book_ID,b.Title,b.Stock ,coalesce(sum(o.Quantity),0) As Order_quantity,
b.Stock-coalesce(sum(o.Quantity),0) as Remaining_Stock
from books b 
left join orders o on b.Book_ID=o.Book_ID
group by b.Book_ID;



