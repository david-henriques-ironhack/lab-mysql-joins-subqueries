USE sakila;
-- 1
SELECT film.title AS TITLE, COUNT(inventory.inventory_id) AS TOTAL_COPIES
FROM film
JOIN inventory
ON film.film_id = inventory.film_id
WHERE film.title = 'Hunchback Impossible'
GROUP BY film.title;
-- 2
SELECT film.title AS LONGER_THAN_AVG_FILMS, film.length AS LENGTH
FROM film
WHERE film.length > (SELECT AVG(film.length) FROM film)
ORDER BY LENGTH DESC; 

-- 3
SELECT film.film_id, film.title AS TITLE, actor.first_name AS `NAME`, actor.last_name AS LAST_NAME
FROM film
JOIN film_actor 
ON film.film_id = film_actor.film_id
JOIN actor 
ON film_actor.actor_id = actor.actor_id
WHERE film.title = "Alone Trip";

SELECT first_name AS `NAME`, last_name AS LAST_NAME
FROM actor
WHERE actor_id IN(SELECT actor_id
FROM film_actor
WHERE film_id = (SELECT film_id FROM film WHERE title = 'Alone Trip'));

-- 4

SELECT film.title AS FAMILY
FROM film
WHERE film.film_id IN( 
SELECT film_category.film_id
FROM film_category
WHERE film_category.category_id =(SELECT category.category_id
FROM category
WHERE category.name ='Family'));

-- 5

SELECT customer.first_name AS FIRST_NAME, customer.last_name AS LAST_NAME, customer.email AS EMAIL
FROM customer
WHERE customer.address_id IN
(SELECT address.address_id
FROM address
WHERE city_id IN
(SELECT city.city_id
FROM city 
WHERE country_id IN
(SELECT country.country_id FROM country WHERE country.country = 'CANADA')));

SELECT customer.first_name AS FIRST_NAME, customer.last_name AS LAST_NAME, customer.email AS EMAIL
FROM customer
JOIN address
ON customer.address_id = address.address_id
JOIN city
ON address.city_id = city.city_id
JOIN country
ON city.country_id = country.country_id
WHERE country.country = 'CANADA';

-- 6
SELECT film.title AS FILMS_MOST_PROLIFIC_ACTOR
FROM film
JOIN film_actor
ON film.film_id = film_actor.film_id
WHERE actor_id = (
SELECT actor_id
FROM film_actor
GROUP BY actor_id
ORDER BY COUNT(film_actor.actor_id) DESC
LIMIT 1);

-- 7
SELECT title AS TITLE
FROM film
WHERE film_id IN (
SELECT film_id
FROM inventory
WHERE inventory_id IN (
SELECT inventory_id
FROM rental
WHERE customer_id =
(SELECT customer_id
FROM payment
GROUP BY customer_id
ORDER BY SUM(payment.amount) DESC
LIMIT 1)));

-- 8
SELECT customer_id, SUM(payment.amount) AS total_amount_spent
FROM payment
GROUP BY customer_id
HAVING total_amount_spent > (
SELECT AVG(total_amount)
FROM (SELECT SUM(payment.amount) AS total_amount
FROM payment
GROUP BY customer_id) 
AS customer_totals)
ORDER BY total_amount_spent DESC;