ALTER TABLE FactOrders
ADD CONSTRAINT fk_fact_product FOREIGN KEY(ProductID) REFERENCES DimProducts(ProductID),
ADD CONSTRAINT fk_fact_customer FOREIGN KEY(CustomerID) REFERENCES DimCustomers(CustomerID),
ADD CONSTRAINT fk_fact_employee FOREIGN KEY(EmployeeID) REFERENCES DimEmployees(EmployeeID),
ADD CONSTRAINT fk_fact_supplier FOREIGN KEY(SupplierID) REFERENCES DimSuppliers(SupplierID),
ADD CONSTRAINT fk_fact_time FOREIGN KEY(TimeID) REFERENCES DimTime(TimeID);
