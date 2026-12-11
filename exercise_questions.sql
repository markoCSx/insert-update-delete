/* 1. Add a new supplier.
2. Add a new product provided by that supplier
3. List all products and their suppliers.
4. Raise the price of your new product by 15%.
5. List the products and prices of all products from that supplier.
6. Delete the new product.
7. Delete the new supplier.
8. List all products.
9. List all suppliers.
 */

insert into suppliers
values (6324124, "Valve", "Gabe Newell", "CEO", "Somewhere", "City", "Kanto", 10467, "United Stattes", "999-999-9999", null, null);

insert into categories
values (9, "Games", "Physical copies of games", null);

insert into products
values (33324, "Game", 6324124, 9, "1 disc", 59.99, 10, 10, null, false);

select products.*, suppliers.CompanyName
from products join northwind.suppliers on products.SupplierID = suppliers.SupplierID;

update products
set UnitPrice = UnitPrice * 1.15
where ProductID = 33324;

select products.*, suppliers.CompanyName
from products join northwind.suppliers on products.SupplierID = suppliers.SupplierID
where CompanyName like '%Valve%';

delete
from products
where SupplierID = 6324124;

delete
from suppliers
where CompanyName like '%Valve%';

select *
from products;

select *
from suppliers;