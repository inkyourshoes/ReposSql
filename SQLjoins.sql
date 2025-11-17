/* joins: select all the computers from the products table:;
using the products table and the categories table, return the product name and the category name */

select p.Name as Product, c.Name as Category
from products as p
inner join categories as c 
On p.CategoryID = c.CategoryID
where c.name = "Computers";

/* joins: find all product names, product prices, and products ratings that have a rating of 5 */

select p.Name, p.Price, r.Rating
from products as p
inner join reviews as r
on p.ProductID = r.ProductID
where r.Rating = 5;

/* joins: find the employee with the most total quantity sold.  use the sum() function and group by */

select CONCAT(e.FirstName, " ", e.LastName) as employee, sum(s.quantity) as total
from employees as e
inner join sales as s
on e.employeeID = s.EmployeeID
group by e.employeeID
having total = (SELECT SUM(sales.Quantity) as total from sales group by sales.EmployeeID order by total desc limit 1);

/* joins: find the name of the department, and the name of the category for Appliances and Games */

select d.Name as Department, c.Name as category from categories as c
inner join departments as d
on d.departmentID = c.departmentID
where c.Name = "Appliances" or c.Name = "Games";

/* joins: find the product name, total # sold, and total price sold,
 for Eagles: Hotel California --You may need to use SUM() */
 
 select 
	p.Name as product, 
	SUM(s.Quantity) as TotalQuantity, 
	SUM(s.PricePerUnit * s.Quantity) as TotalValue 
 from 
	products as p
	inner join 
	sales as s on p.productID = s.ProductID
 where p.Name = 'Eagles: Hotel California';

/* joins: find Product name, reviewer name, rating, and comment on the Visio TV. (only return for the lowest rating!) */

select p.name as product, r.reviewer, r.rating, r.comment
from reviews as r 
inner join products as p
on p.ProductID = r.ProductID
where p.Name = "Visio TV"
order by r.Rating
limit 1;

-- ------------------------------------------ Extra - May be difficult

/* Your goal is to write a query that serves as an employee sales report.

This query should return the employeeID, the employee's first and last name, the name of each product, how many of that product they sold */

SELECT 
    s.employeeID,
    e.firstName,
    e.lastName,
    p.name AS productName,
    s.quantity
FROM sales s
JOIN employees e ON s.employeeID = e.employeeID
JOIN products p ON s.productID = p.productID;
