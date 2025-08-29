CREATE table customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name varchar(100) NOT NULL );

insert into customers (customer_id, customer_name) values (1, "BabyJay");
insert into customers (customer_id, customer_name) values (2, "Jay");

CREATE table orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    product varchar(50)NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
    ON DELETE CASCADE
    ON UPDATE CASCADE
);

insert into orders (order_id, customer_id, product) values (1, 1, "SABON");