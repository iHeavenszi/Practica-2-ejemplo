INSERT INTO DimProducts
SELECT id,product_name,category FROM northwind.products;

INSERT INTO DimCustomers
SELECT id,company,city,country_region FROM northwind.customers;

INSERT INTO DimEmployees
SELECT id,first_name,last_name FROM northwind.employees;

INSERT INTO DimSuppliers
SELECT id,company,country_region FROM northwind.suppliers;

INSERT INTO DimTime(DateValue,Year,Month,Day)
SELECT DISTINCT DATE(order_date),YEAR(order_date),MONTH(order_date),DAY(order_date)
FROM northwind.orders
WHERE order_date IS NOT NULL;

INSERT INTO FactOrders(ProductID,CustomerID,EmployeeID,SupplierID,TimeID,Price,Amount)
SELECT od.product_id,o.customer_id,o.employee_id,
CAST(SUBSTRING_INDEX(p.supplier_ids,',',1) AS UNSIGNED),
t.TimeID,od.unit_price,od.quantity
FROM northwind.order_details od
JOIN northwind.orders o ON od.order_id=o.id
JOIN northwind.products p ON od.product_id=p.id
JOIN DimTime t ON DATE(o.order_date)=t.DateValue;
