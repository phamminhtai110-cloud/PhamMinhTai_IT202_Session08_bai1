-- =====================================================
-- SALES MANAGEMENT SYSTEM DATABASE
-- =====================================================

CREATE DATABASE SalesManagementDB;
USE SalesManagementDB;

-- =====================================================
-- 1. BẢNG CUSTOMER
-- =====================================================

CREATE TABLE Customer (
    CustomerID INT PRIMARY KEY AUTO_INCREMENT,
    FullName VARCHAR(100) NOT NULL,
    Email VARCHAR(100) NOT NULL UNIQUE,
    Gender VARCHAR(10),
    DateOfBirth DATE
);

-- =====================================================
-- 2. BẢNG CATEGORY
-- =====================================================

CREATE TABLE Category (
    CategoryID INT PRIMARY KEY AUTO_INCREMENT,
    CategoryName VARCHAR(100) NOT NULL
);

-- =====================================================
-- 3. BẢNG PRODUCT
-- =====================================================

CREATE TABLE Product (
    ProductID INT PRIMARY KEY AUTO_INCREMENT,
    ProductName VARCHAR(150) NOT NULL,
    Price DECIMAL(18,2) NOT NULL CHECK (Price >= 0),
    CategoryID INT NOT NULL,

    FOREIGN KEY (CategoryID)
        REFERENCES Category(CategoryID)
);

-- =====================================================
-- 4. BẢNG ORDERS
-- =====================================================

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY AUTO_INCREMENT,
    CustomerID INT NOT NULL,
    OrderDate DATETIME DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (CustomerID)
        REFERENCES Customer(CustomerID)
);

-- =====================================================
-- 5. BẢNG ORDER_DETAIL
-- =====================================================

CREATE TABLE Order_Detail (
    OrderID INT,
    ProductID INT,
    Quantity INT NOT NULL CHECK (Quantity > 0),
    UnitPrice DECIMAL(18,2) NOT NULL CHECK (UnitPrice >= 0),

    PRIMARY KEY (OrderID, ProductID),

    FOREIGN KEY (OrderID)
        REFERENCES Orders(OrderID),

    FOREIGN KEY (ProductID)
        REFERENCES Product(ProductID)
);

-- =====================================================
-- INSERT DỮ LIỆU MẪU
-- =====================================================

-- CATEGORY

INSERT INTO Category (CategoryName)
VALUES
('Electronics'),
('Food'),
('Fashion');

-- CUSTOMER

INSERT INTO Customer (
    FullName,
    Email,
    Gender,
    DateOfBirth
)
VALUES
('Nguyen Van A', 'a@gmail.com', 'Male', '2000-05-10'),
('Tran Thi B', 'b@gmail.com', 'Female', '2001-09-20'),
('Le Van C', 'c@gmail.com', 'Male', '1999-12-15');

-- PRODUCT

INSERT INTO Product (
    ProductName,
    Price,
    CategoryID
)
VALUES
('iPhone 15', 25000000, 1),
('Milk', 35000, 2),
('T-Shirt', 250000, 3);

-- ORDERS

INSERT INTO Orders (
    CustomerID
)
VALUES
(1),
(2);

-- ORDER DETAIL

INSERT INTO Order_Detail (
    OrderID,
    ProductID,
    Quantity,
    UnitPrice
)
VALUES
(1, 1, 1, 25000000),
(1, 2, 2, 35000),
(2, 3, 1, 250000);

-- =====================================================
-- KIỂM TRA DỮ LIỆU
-- =====================================================

SELECT * FROM Customer;
SELECT * FROM Category;
SELECT * FROM Product;
SELECT * FROM Orders;
SELECT * FROM Order_Detail;