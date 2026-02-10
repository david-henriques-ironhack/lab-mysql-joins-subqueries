USE sakila;

-- Q1
SELECT
	title,
    COUNT(inventory_id) AS stock_count
FROM film
INNER JOIN inventory
	ON film.film_id = inventory.film_id
WHERE title = 'Hunchback Impossible'
GROUP BY title;

-- Q2
SELECT AVG(length) FROM film;

SELECT
	title,
    length
FROM film
WHERE length > (SELECT AVG(length) FROM film)
ORDER BY length;

-- Q3

SELECT
	first_name,
    last_name
FROM film 
INNER JOIN film_actor
	ON film_actor.film_id = film.film_id
INNER JOIN actor
	ON actor.actor_id = film_actor.actor_id
WHERE title = 'Alone Trip';

-- Q4

SELECT 
	title,
    name AS category_name
FROM film
INNER JOIN film_category
	ON film_category.film_id = film.film_id
INNER JOIN category
	ON category.category_id = film_category.category_id
WHERE name = 'Family';

-- Q5

SELECT 
	first_name,
    last_name,
    email
FROM customer
WHERE address_id in (
SELECT address_id FROM address WHERE city_id IN 
	(SELECT city_id FROM city WHERE country_id = 
		(SELECT country_id FROM country WHERE country = 'Canada'))
);


SELECT 
	first_name,
    last_name,
    email,
    city
FROM customer
INNER JOIN address
	ON address.address_id = customer.address_id
INNER JOIN city
	ON city.city_id = address.city_id
INNER JOIN country
	ON country.country_id = city.country_id
WHERE country = 'Canada';

-- Q6

SELECT * FROM actor;

CREATE TEMPORARY TABLE most_popular_acotr AS 
SELECT 
	actor_id, 
	COUNT(film_id) AS film_count
FROM film_actor 
GROUP BY actor_id
ORDER BY film_count DESC
LIMIT 1;

CREATE TEMPORARY TABLE film_id_MA AS
SELECT 
	film_id
FROM film_actor
WHERE actor_id = (SELECT actor_id FROM most_popular_acotr);

SELECT title
FROM film 
WHERE film_id IN (SELECT film_id FROM film_id_MA);

-- Q7

WITH most_prof_id AS(
SELECT customer_id, SUM(amount) AS total_amount
FROM payment
GROUP BY  customer_id
ORDER BY total_amount DESC
LIMIT 1
), 
inventoty_id AS(
SELECT inventory_id
FROM rental
WHERE rental.customer_id IN (SELECT customer_id FROM most_prof_id)
),
film_ids AS (
SELECT film_id
FROM inventory
WHERE inventory.inventory_id IN (SELECT inventory_id FROM inventoty_id)
), 
films AS(
SELECT title
FROM film
WHERE film.film_id IN (SELECT film_id FROM film_ids)
) SELECT * FROM films;




-- Q8
WITH avg_amount_per_cust AS(
SELECT 
	customer_id, 
	AVG(amount)  as avg_amount_pc
FROM payment 
GROUP BY customer_id
),
avg_amount as (
SELECT
	AVG(avg_amount_pc) AS avg_amount
FROM 
	avg_amount_per_cust
)
SELECT
	customer_id,
	SUM(amount) AS total_amount
FROM payment
GROUP BY customer_id
HAVING total_amount > (SELECT * FROM avg_amount)
ORDER BY total_amount DESC;

