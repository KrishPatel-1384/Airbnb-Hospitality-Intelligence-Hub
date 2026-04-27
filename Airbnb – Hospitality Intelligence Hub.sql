create database Airbnb;

use Airbnb;

CREATE TABLE Listings (
    id INT PRIMARY KEY,
    name TEXT,
    host_id INT,
    host_name VARCHAR(255),
    neighbourhood_group VARCHAR(255),
    neighbourhood VARCHAR(255),
    room_type VARCHAR(255)
);


CREATE TABLE Booking_Details (
    listing_id INT,
    price INT,
    minimum_nights INT,
    number_of_reviews INT,
    reviews_per_month FLOAT,
    calculated_host_listings_count INT,
    availability_365 INT,
    FOREIGN KEY (listing_id) REFERENCES Listings(id)
);

select * from Listings;
select * from Booking_Details;


SELECT name FROM Listings;

SELECT COUNT(*) AS total_listings FROM Listings;

SELECT COUNT(*) AS total_listings FROM Listings;

SELECT COUNT(listing_id) AS total_booking_records FROM Booking_Details;

SELECT host_id FROM Listings;

SELECT DISTINCT host_name FROM Listings;

SELECT DISTINCT neighbourhood_group FROM Listings;

SELECT DISTINCT neighbourhood FROM Listings;

SELECT DISTINCT room_type FROM Listings;

SELECT * FROM Listings 
WHERE neighbourhood_group IN ('Brooklyn', 'Manhattan');

SELECT MAX(price) FROM Booking_Details;

SELECT MIN(price) FROM Booking_Details;

SELECT AVG(price) FROM Booking_Details;

SELECT MIN(minimum_nights) FROM Booking_Details;

SELECT MAX(minimum_nights) FROM Booking_Details;

SELECT AVG(availability_365) FROM Booking_Details;

SELECT listing_id, availability_365 FROM Booking_Details 
WHERE availability_365 > 300;

SELECT COUNT(listing_id) FROM Booking_Details 
WHERE price BETWEEN 300 AND 400;

SELECT COUNT(listing_id) FROM Booking_Details 
WHERE minimum_nights < 5;

SELECT COUNT(listing_id) FROM Booking_Details 
WHERE minimum_nights > 100;

SELECT * FROM Listings l 
JOIN Booking_Details b ON l.id = b.listing_id;

SELECT l.host_name, b.price FROM Listings l 
JOIN Booking_Details b ON l.id = b.listing_id;

SELECT l.room_type, b.price FROM Listings l 
JOIN Booking_Details b ON l.id = b.listing_id;

SELECT l.neighbourhood_group, b.minimum_nights FROM Listings l 
JOIN Booking_Details b ON l.id = b.listing_id;

SELECT l.neighbourhood, b.availability_365 FROM Listings l 
JOIN Booking_Details b ON l.id = b.listing_id;

SELECT l.neighbourhood_group, SUM(b.price) FROM Listings l 
JOIN Booking_Details b ON l.id = b.listing_id 
GROUP BY l.neighbourhood_group;

SELECT l.neighbourhood_group, MAX(b.price) FROM Listings l 
JOIN Booking_Details b ON l.id = b.listing_id 
GROUP BY l.neighbourhood_group;

SELECT l.neighbourhood_group, MAX(b.minimum_nights) FROM Listings l 
JOIN Booking_Details b ON l.id = b.listing_id 
GROUP BY l.neighbourhood_group;

SELECT l.neighbourhood, MAX(b.reviews_per_month) FROM Listings l 
JOIN Booking_Details b ON l.id = b.listing_id 
GROUP BY l.neighbourhood;

SELECT room_type, MAX(price) FROM Listings l 
JOIN Booking_Details b ON l.id = b.listing_id 
GROUP BY room_type;

SELECT room_type, AVG(number_of_reviews) FROM Listings l 
JOIN Booking_Details b ON l.id = b.listing_id 
GROUP BY room_type;

SELECT room_type, AVG(price) FROM Listings l 
JOIN Booking_Details b ON l.id = b.listing_id 
GROUP BY room_type;

SELECT room_type, AVG(minimum_nights) FROM Listings l 
JOIN Booking_Details b ON l.id = b.listing_id 
GROUP BY room_type;

SELECT room_type, AVG(price) FROM Listings l 
JOIN Booking_Details b ON l.id = b.listing_id 
GROUP BY room_type 
HAVING AVG(price) < 100;

SELECT neighbourhood, AVG(minimum_nights) FROM Listings l 
JOIN Booking_Details b ON l.id = b.listing_id 
GROUP BY neighbourhood 
HAVING AVG(minimum_nights) > 5;

SELECT * FROM Listings 
WHERE id IN (SELECT listing_id FROM Booking_Details WHERE price > 200);

SELECT * FROM Booking_Details 
WHERE listing_id IN (SELECT id FROM Listings WHERE host_id = 314941);

SELECT l1.id AS id1, l2.id AS id2, l1.host_id 
FROM Listings l1 
JOIN Listings l2 ON l1.host_id = l2.host_id 
WHERE l1.id < l2.id;

SELECT * FROM Listings WHERE name LIKE '%cozy%';

SELECT b.price, l.host_id, l.neighbourhood_group 
FROM Listings l 
JOIN Booking_Details b ON l.id = b.listing_id 
WHERE l.neighbourhood_group = 'Manhattan';

SELECT l.id, l.host_name, l.neighbourhood, b.price 
FROM Listings l 
JOIN Booking_Details b ON l.id = b.listing_id 
WHERE l.neighbourhood IN ('Upper West Side', 'Williamsburg') 
AND b.price > 100;

SELECT l.id, l.host_name, l.neighbourhood, b.price 
FROM Listings l 
JOIN Booking_Details b ON l.id = b.listing_id 
WHERE l.host_name = 'Elise' AND l.neighbourhood = 'Bedford-Stuyvesant';

SELECT l.host_name, b.availability_365, b.minimum_nights 
FROM Listings l 
JOIN Booking_Details b ON l.id = b.listing_id 
WHERE b.availability_365 > 100 AND b.minimum_nights > 100;

SELECT l.id, l.host_name, b.number_of_reviews, b.reviews_per_month 
FROM Listings l 
JOIN Booking_Details b ON l.id = b.listing_id 
WHERE b.number_of_reviews > 500 AND b.reviews_per_month > 5;

SELECT l.neighbourhood_group, SUM(b.number_of_reviews) 
FROM Listings l 
JOIN Booking_Details b ON l.id = b.listing_id 
GROUP BY l.neighbourhood_group 
ORDER BY SUM(b.number_of_reviews) DESC 
LIMIT 1;

SELECT l.host_name, SUM(b.price) 
FROM Listings l 
JOIN Booking_Details b ON l.id = b.listing_id 
GROUP BY l.host_name 
ORDER BY SUM(b.price) ASC 
LIMIT 1;

SELECT l.host_name, SUM(b.price) 
FROM Listings l 
JOIN Booking_Details b ON l.id = b.listing_id 
GROUP BY l.host_name 
ORDER BY SUM(b.price) DESC 
LIMIT 1;

SELECT host_name FROM Listings 
WHERE id = (SELECT listing_id FROM Booking_Details ORDER BY price DESC LIMIT 1);

SELECT DISTINCT l.neighbourhood_group FROM Listings l 
JOIN Booking_Details b ON l.id = b.listing_id 
WHERE b.price < 100;

SELECT l.room_type, MAX(b.price) AS max_price, AVG(b.availability_365) AS avg_availability 
FROM Listings l 
JOIN Booking_Details b ON l.id = b.listing_id 
GROUP BY l.room_type 
ORDER BY max_price ASC;

