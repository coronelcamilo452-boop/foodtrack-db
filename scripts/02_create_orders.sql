-- FoodTrack: tablas de pedidos
USE FoodTrack;
GO

-- Tabla de pedidos
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    foodtruck_id INT NOT NULL,
    order_date DATE NOT NULL,
    status NVARCHAR(20) NOT NULL DEFAULT 'pendiente',
    total DECIMAL(10,2) NOT NULL CHECK (total >= 0),
    CONSTRAINT FK_orders_foodtruck
        FOREIGN KEY (foodtruck_id) REFERENCES foodtrucks(foodtruck_id)
);

-- Tabla de detalle de pedidos
CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    CONSTRAINT FK_items_order
        FOREIGN KEY (order_id) REFERENCES orders(order_id),
    CONSTRAINT FK_items_product
        FOREIGN KEY (product_id) REFERENCES products(product_id)
);