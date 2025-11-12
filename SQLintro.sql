
-- find all products

SELECT * FROM products;

-- find all products that cost $1400
SELECT * FROM products 
WHERE Price = 1400;

-- find all products that cost $11.99 or $13.99
SELECT * FROM products 
WHERE Price = 11.99 or Price = 13.99;

-- find all products that do NOT cost 11.99 - using NOT
select * from products 
where NOT price = 11.99;

-- find all products and sort them by price from greatest to least
select * from products 
ORDER BY price desc;

-- find all employees who don't have a middle initial
select * from employees 
where MiddleInitial is null;

-- find distinct product prices
select DISTINCT(price) from products;

-- find all employees whose first name starts with the letter ‘j’
select * from employees 
where firstname like 'j%';

-- find all Macbooks
select * from products 
where name like '%macbook%';

-- find all products that are on sale
select * from products
where Onsale = 1;

-- find the average price of all products
select avg price from products;

-- find all Geek Squad employees who don't have a middle initial
select * from employees
where title like '%Geek squad%' and middleinitial = null;

-- find all products from the products table whose stock level is in the range -- of 500 to 1200. Order by Price from least to greatest. Hint: Use the between keyword
select * from products 
where stocklevel between 500 and 1200
order by price asc;
