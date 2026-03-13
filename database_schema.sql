CREATE TABLE pizza_sales (
    pizza_id           NUMBER PRIMARY KEY,
    order_id           NUMBER,
    pizza_name_id      VARCHAR2(50),
    quantity           NUMBER,
    order_date         DATE,
    order_time         VARCHAR2(20),
    unit_price         NUMBER,
    total_price        NUMBER,
    pizza_size         VARCHAR2(5),
    pizza_category     VARCHAR2(50),
    pizza_ingredients  VARCHAR2(500),
    pizza_name         VARCHAR2(100)
);