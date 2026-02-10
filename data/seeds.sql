-- OmniShop Seed Data

-- Users
-- Passwords should be hashed in real app, these are placeholders
INSERT INTO
    `users` (
        `username`,
        `email`,
        `password_hash`,
        `role`
    )
VALUES (
        'admin',
        'admin@omnishop.com',
        '$2y$10$hashedAdminPassword',
        'ADMIN'
    ),
    (
        'john_doe',
        'john@example.com',
        '$2y$10$hashedUserPassword',
        'USER'
    ),
    (
        'jane_smith',
        'jane@example.com',
        '$2y$10$hashedUserPassword',
        'USER'
    );

-- Categories
INSERT INTO
    `categories` (`name`, `slug`, `parent_id`)
VALUES (
        'Electronics',
        'electronics',
        NULL
    ),
    ('Computers', 'computers', 1),
    (
        'Smartphones',
        'smartphones',
        1
    ),
    (
        'Accessories',
        'accessories',
        1
    ),
    ('Books', 'books', NULL);

-- Products
INSERT INTO
    `products` (
        `name`,
        `slug`,
        `description`,
        `price`,
        `stock`,
        `category_id`,
        `image_url`,
        `active`
    )
VALUES (
        'Laptop Pro X',
        'laptop-pro-x',
        'High performance laptop for professionals',
        1299.99,
        50,
        2,
        'images/laptop.jpg',
        1
    ),
    (
        'Smartphone Z',
        'smartphone-z',
        'Latest usage smartphone',
        799.50,
        100,
        3,
        'images/phone.jpg',
        1
    ),
    (
        'Wireless Headphones',
        'wireless-headphones',
        'Noise cancelling headphones',
        199.00,
        200,
        4,
        'images/headphones.jpg',
        1
    ),
    (
        'Programming 101',
        'programming-101',
        'Learn to code from scratch',
        29.99,
        500,
        5,
        'images/book.jpg',
        1
    );

-- Orders
INSERT INTO
    `orders` (
        `user_id`,
        `total_amount`,
        `status`,
        `shipping_address`
    )
VALUES (
        2,
        829.49,
        'SHIPPED',
        '123 Main St, Anytown'
    ),
    (
        3,
        1299.99,
        'PENDING',
        '456 Oak Ave, Othercity'
    );

-- Order Items
INSERT INTO
    `order_items` (
        `order_id`,
        `product_id`,
        `quantity`,
        `unit_price`
    )
VALUES (1, 2, 1, 799.50),
    (1, 4, 1, 29.99),
    (2, 1, 1, 1299.99);

-- Reviews
INSERT INTO
    `reviews` (
        `user_id`,
        `product_id`,
        `rating`,
        `comment`
    )
VALUES (2, 2, 5, 'Great phone!'),
    (
        3,
        1,
        4,
        'Very fast, but a bit heavy.'
    );