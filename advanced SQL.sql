--Answer1--
--A Common table Expression (CTE) is a temporary result set defined within a SQL statement. It simplifies complex nested queries, improves logical flows and code clarity--
--Answer2--
--A view is updatable when each row maps directly to a single row in one base table, and read-only when joins, aggregates, or grouping make that mapping ambiguous--
--Answer3--
--Stored procedures improves performances, offers better security. It can also be resued when needed--
--Answer4--
--A Trigger is a block of SQL that executes automatically when an event occurs. Use case when a trigger is essential. When a transaction is made in bank, every update or delete on a transaction must be logged, The trigger writes old and new values into the table automatatically without manual entry.
--Answer5--
--Data Modelling provides a clear blueprint of how data is organized in the database. This reduces design errors and makes easier to expand or modify--
--Normalization eliminates data redundancy and improves data integrity--
--Answer6--
with Revenue as (select p.ProductID, p.ProductName, SUM(p.Price * s.Quantity) AS TotalRevenue FROM Products as p join Sales as s on p.ProductID = s.ProductID group by p.ProductID, p.ProductName)
select * from Revenue where TotalRevenue > 3000;
--Answer7--
create view vw_CategorySummary as select Category,count(ProductID) as TotalProducts, avg(Price) as AveragePrice from Products group by Category;
--Answer8--
create view productview1 as select ProductID, ProductName, Price from Products;
update productview1 set Price = 2400 where ProductID = 1;
--Answer9--
delimiter//
create procedure ProductsByCategory(in p_Category varchar(50))
begin 
select * from products where category=p_Category; 
end// 
delimiter;
call ProductsByCategory('Electronics');
--Answer10--
create table ProductArchive (
    ProductID int,
    ProductName varchar(100),
    Category varchar(50),
    Price decimal(10,2),
    DeletedAt timestamp
);
delimiter //
create trigger AfterDeleteProduct after delete on  Products for each row
begin 
insert into ProductArchive (ProductID, ProductName, Category, Price, DeletedAt) values (Old.ProductID, old.ProductName, old.Category, old.Price, now());
end //
delimiter ;



