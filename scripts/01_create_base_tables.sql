-- FoodTrack: creación de tablas base
-- Autor: (Ramon gonzalo Coronel)

USE FoodTrack;
GO

-- Tabla de foodtrucks
CREATE TABLE foodtrucks (
    foodtruck_id INT PRIMARY KEY,
    name NVARCHAR(100) NOT NULL,
    cuisine_type NVARCHAR(50) NOT NULL,
    city NVARCHAR(100) NOT NULL
);

-- Tabla de ubicaciones
CREATE TABLE locations (
    location_id INT PRIMARY KEY,
    foodtruck_id INT NOT NULL,
    location_date DATE NOT NULL,
    zone NVARCHAR(100) NOT NULL,
    CONSTRAINT FK_locations_foodtruck
        FOREIGN KEY (foodtruck_id) REFERENCES foodtrucks(foodtruck_id)
);

-- Tabla de productos
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    foodtruck_id INT NOT NULL,
    name NVARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL CHECK (price > 0),
    stock INT NOT NULL DEFAULT 0 CHECK (stock >= 0),
    CONSTRAINT FK_products_foodtruck
        FOREIGN KEY (foodtruck_id) REFERENCES foodtrucks(foodtruck_id)
);