DROP TABLE IF EXISTS prj_OrderDetails;
DROP TABLE IF EXISTS prj_Orders;
DROP TABLE IF EXISTS prj_Products;
DROP TABLE IF EXISTS prj_Suppliers;
DROP TABLE IF EXISTS prj_Categories;
DROP TABLE IF EXISTS prj_Customers;

CREATE TABLE prj_Categories (
  CategoryID INT PRIMARY KEY,
  CategoryName VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE prj_Suppliers (
  SupplierID INT PRIMARY KEY,
  SupplierName VARCHAR(120) NOT NULL,
  ContactEmail VARCHAR(120) NOT NULL UNIQUE
);

CREATE TABLE prj_Customers (
  CustomerID INT PRIMARY KEY,
  FirstName VARCHAR(60) NOT NULL,
  LastName VARCHAR(60) NOT NULL,
  Email VARCHAR(120) NOT NULL UNIQUE,
  Phone VARCHAR(25),
  Address VARCHAR(200)
);

CREATE TABLE prj_Products (
  ProductID INT PRIMARY KEY,
  ProductName VARCHAR(120) NOT NULL,
  Price DECIMAL(10,2) NOT NULL CHECK (Price >= 0),
  Stock INT NOT NULL CHECK (Stock >= 0),
  CategoryID INT NOT NULL,
  SupplierID INT NOT NULL,
  CONSTRAINT fk_products_category FOREIGN KEY (CategoryID) REFERENCES prj_Categories(CategoryID),
  CONSTRAINT fk_products_supplier FOREIGN KEY (SupplierID) REFERENCES prj_Suppliers(SupplierID)
);

CREATE TABLE prj_Orders (
  OrderID INT PRIMARY KEY,
  OrderDate DATE NOT NULL,
  CustomerID INT NOT NULL,
  CONSTRAINT fk_orders_customer FOREIGN KEY (CustomerID) REFERENCES prj_Customers(CustomerID)
);

CREATE TABLE prj_OrderDetails (
  DetailID INT PRIMARY KEY,
  OrderID INT NOT NULL,
  ProductID INT NOT NULL,
  Quantity INT NOT NULL CHECK (Quantity > 0),
  CONSTRAINT fk_details_order FOREIGN KEY (OrderID) REFERENCES prj_Orders(OrderID),
  CONSTRAINT fk_details_product FOREIGN KEY (ProductID) REFERENCES prj_Products(ProductID)
);
