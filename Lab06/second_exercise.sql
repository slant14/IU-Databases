DROP TABLE IF EXISTS order_item;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS item;
DROP TABLE IF EXISTS customer;


CREATE TABLE customer (
    customer_id     INT PRIMARY KEY,
    full_name       VARCHAR(150),
    address         VARCHAR(200),
    phone_number    VARCHAR(20)
);

CREATE TABLE orders (
    order_id        INT PRIMARY KEY,
    order_date      DATE,
    order_time      TIME,
    customer_id     INT,
    FOREIGN KEY (customer_id) REFERENCES customer(customer_id)
);

CREATE TABLE item (
    item_id         INT PRIMARY KEY,
    description     VARCHAR(255),
    price           DECIMAL(10, 2)
);

CREATE TABLE order_item (
    order_id        INT,
    item_id         INT,
    quantity        INT,
    PRIMARY KEY (order_id, item_id),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (item_id) REFERENCES item(item_id)
);
