CREATE DATABASE ss05_bt01;
USE ss05_bt01;

CREATE TABLE Restaurants (
    restaurant_id INT PRIMARY KEY AUTO_INCREMENT,
    restaurant_name VARCHAR(100),
    address VARCHAR(255),
    district VARCHAR(50),
    rating DECIMAL(2,1)
);

INSERT INTO Restaurants (restaurant_name, address, district, rating) VALUES
('Quán A', '123 Lê Lợi', 'Quận 1', 4.5),
('Quán B', '456 Nguyễn Huệ', 'Quận 1', 3.0),
('Quán C', '789 Võ Văn Tần', 'Quận 3', 4.2),
('Quán D', '101 Hai Bà Trưng', 'Quận 3', 2.5),
('Quán E', '202 CMT8', 'Quận 10', 4.8);

SELECT restaurant_name, address, rating
FROM Restaurants
WHERE (district = 'Quận 1' OR district = 'Quận 3')
  AND rating > 4.0;