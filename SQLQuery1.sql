
USE DatabaseKT;
GO

-- 1. Таблица клиентов
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name NVARCHAR(100) NOT NULL,
    email NVARCHAR(100)
);

-- 2. Таблица категорий
CREATE TABLE categories (
    category_id INT PRIMARY KEY,
    name NVARCHAR(100) NOT NULL
);

-- 3. Таблица продуктов
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    name NVARCHAR(100) NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    category_id INT FOREIGN KEY REFERENCES categories(category_id)
);

-- 4. Таблица заказов
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT FOREIGN KEY REFERENCES customers(customer_id),
    order_date DATE NOT NULL
);

-- 5. Состав заказов
CREATE TABLE order_items (
    order_id INT FOREIGN KEY REFERENCES orders(order_id),
    product_id INT FOREIGN KEY REFERENCES products(product_id),
    quantity INT NOT NULL,
    PRIMARY KEY (order_id, product_id)
);
GO

-- Добавление клиентов
INSERT INTO customers VALUES
(1, N'Анна', 'anna@mail.com'),
(2, N'Борис', 'boris@mail.com'),
(3, N'Мария', 'maria@mail.com'),
(4, N'Олег', 'oleg@mail.com');

-- Добавление категорий
INSERT INTO categories VALUES
(1, N'Электроника'),
(2, N'Книги'),
(3, N'Дом');

-- Добавление продуктов
INSERT INTO products VALUES
(1, N'Ноутбук', 1000, 1),
(2, N'Телефон', 700, 1),
(3, N'Наушники', 100, 1),
(4, N'Книга SQL', 50, 2),
(5, N'Роман', 20, 2),
(6, N'Стул', 150, 3),
(7, N'Лампа', 50, 3),
(8, N'Фотоаппарат', 500, 1);

-- Добавление заказов
INSERT INTO orders VALUES
(100, 1, DATEFROMPARTS(YEAR(GETDATE()), MONTH(GETDATE()), 2)),
(101, 2, DATEFROMPARTS(YEAR(GETDATE()), MONTH(GETDATE()), 3)),
(102, 3, '2025-05-10'),
(103, 1, '2025-08-15');

-- Добавление товаров в заказы
INSERT INTO order_items VALUES
(100, 1, 1),
(100, 3, 2),
(101, 2, 1),
(102, 4, 2),
(103, 6, 1);
GO
