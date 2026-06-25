CREATE TABLE FactOrders(
FactID INT AUTO_INCREMENT PRIMARY KEY,
ProductID INT,
CustomerID INT,
EmployeeID INT,
SupplierID INT,
TimeID INT,
Price DECIMAL(10,2),
Amount INT
);
