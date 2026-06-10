IF EXISTS (SELECT name FROM sys.databases WHERE name = N'StroiMaterialy')
    DROP DATABASE StroiMaterialy;
GO

CREATE DATABASE StroiMaterialy;
GO
USE StroiMaterialy;
GO

CREATE TABLE Categories (
    category_id INT PRIMARY KEY IDENTITY,
    name NVARCHAR(100) NOT NULL
);

CREATE TABLE Manufacturers (
    manufacturer_id INT PRIMARY KEY IDENTITY,
    name NVARCHAR(100) NOT NULL
);

CREATE TABLE Suppliers (
    supplier_id INT PRIMARY KEY IDENTITY,
    name NVARCHAR(100) NOT NULL
);

CREATE TABLE Units (
    unit_id INT PRIMARY KEY IDENTITY,
    name NVARCHAR(50) NOT NULL
);

CREATE TABLE Users (
    user_id INT PRIMARY KEY IDENTITY,
    full_name NVARCHAR(200) NOT NULL,
    login NVARCHAR(100) NOT NULL UNIQUE,
    password NVARCHAR(100) NOT NULL,
    role NVARCHAR(50) NOT NULL
);

CREATE TABLE Products (
    product_id INT PRIMARY KEY IDENTITY,
    article NVARCHAR(20) NOT NULL,
    name NVARCHAR(200) NOT NULL,
    category_id INT FOREIGN KEY REFERENCES Categories(category_id),
    description NVARCHAR(MAX),
    manufacturer_id INT FOREIGN KEY REFERENCES Manufacturers(manufacturer_id),
    supplier_id INT FOREIGN KEY REFERENCES Suppliers(supplier_id),
    price DECIMAL(10,2) NOT NULL,
    unit_id INT FOREIGN KEY REFERENCES Units(unit_id),
    stock_quantity INT NOT NULL DEFAULT 0,
    discount INT NOT NULL DEFAULT 0,
    image_path NVARCHAR(500) NULL
);

CREATE TABLE Orders (
    order_id INT PRIMARY KEY IDENTITY,
    article NVARCHAR(100) NOT NULL,
    status NVARCHAR(50) NOT NULL,
    order_date DATE,
    delivery_date DATE,
    client_name NVARCHAR(200)
);
GO

-- Categories
INSERT INTO Categories (name) VALUES (N'Общестроительные материалы');
INSERT INTO Categories (name) VALUES (N'Стеновые материалы');
INSERT INTO Categories (name) VALUES (N'Защита головы');
INSERT INTO Categories (name) VALUES (N'Сухие смеси');

-- Manufacturers
INSERT INTO Manufacturers (name) VALUES (N'М500');
INSERT INTO Manufacturers (name) VALUES (N'Изостронг');
INSERT INTO Manufacturers (name) VALUES (N'Павловский завод');
INSERT INTO Manufacturers (name) VALUES (N'Исток');
INSERT INTO Manufacturers (name) VALUES (N'Weber');

-- Suppliers
INSERT INTO Suppliers (name) VALUES (N'М500');
INSERT INTO Suppliers (name) VALUES (N'Изостронг');
INSERT INTO Suppliers (name) VALUES (N'Павловский завод');
INSERT INTO Suppliers (name) VALUES (N'Исток');
INSERT INTO Suppliers (name) VALUES (N'Weber');

-- Units
INSERT INTO Units (name) VALUES (N'шт.');

-- Users
INSERT INTO Users (full_name, login, password, role)
VALUES (N'Ворсин Петр Евгеньевич', N'94d5ous@gmail.com', N'uzWC67', N'Администратор');

INSERT INTO Users (full_name, login, password, role)
VALUES (N'Степанов Михаил Артёмович', N'1diph5e@tutanota.com', N'8ntwUp', N'Менеджер');

INSERT INTO Users (full_name, login, password, role)
VALUES (N'Михайлюк Анна Вячеславовна', N'5d4zbu@tutanota.com', N'rwVDh9', N'Клиент');

-- Products
-- article | name | unit(1=шт.) | price | manufacturer | supplier | category | stock_quantity | discount
INSERT INTO Products (article, name, category_id, manufacturer_id, supplier_id, price, unit_id, stock_quantity, discount)
VALUES (N'PMEZMH', N'Цемент', 1, 1, 1, 440.00, 1, 8, 34);

INSERT INTO Products (article, name, category_id, manufacturer_id, supplier_id, price, unit_id, stock_quantity, discount)
VALUES (N'BPV4MM', N'Пленка техническая', 1, 2, 2, 8.00, 1, 8, 2);

INSERT INTO Products (article, name, category_id, manufacturer_id, supplier_id, price, unit_id, stock_quantity, discount)
VALUES (N'ZR70B4', N'Кирпич', 2, 3, 3, 16.00, 1, 3, 0);

INSERT INTO Products (article, name, category_id, manufacturer_id, supplier_id, price, unit_id, stock_quantity, discount)
VALUES (N'GN6ICZ', N'Каска защитная', 3, 4, 4, 154.00, 1, 15, 8);

INSERT INTO Products (article, name, category_id, manufacturer_id, supplier_id, price, unit_id, stock_quantity, discount)
VALUES (N'ASPXSG', N'Ровнитель', 4, 5, 5, 711.00, 1, 10, 20);
GO
