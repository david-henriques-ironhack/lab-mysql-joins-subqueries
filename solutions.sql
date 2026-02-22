-- Add you solution queries below:
USE sakila;
/*1*/
SELECT COUNT(*) AS copies
FROM inventory
WHERE film_id = (
	SELECT film_id
	FROM film
	WHERE title = "Hunchback Impossible");

/*2*/
SELECT title, film.length
FROM film
WHERE film.length > (
	SELECT AVG(film.length)
	FROM film);

/*3*/
SELECT first_name, last_name
FROM actor
WHERE actor_id IN (
	SELECT actor_id
	FROM film_actor
	WHERE film_id = (
	SELECT film_id
	FROM film
	WHERE title = "Alone trip"));

/*4*/
SELECT title
FROM film
WHERE film_id IN (
	SELECT film_id
	FROM film_category
	WHERE category_id = (
		SELECT category_id
		FROM category
		WHERE category.name = "family"));

 
/*5*/
/*SUBQUERY*/
SELECT first_name, last_name, email
FROM customer
WHERE address_id IN (
	SELECT address_id
	FROM address
	WHERE city_id IN (
		SELECT city_id
		FROM city
		WHERE country_id = (
			SELECT country_id
			FROM country
			WHERE country = "Canada")));

/*With JOIN*/
SELECT first_name, last_name, email
FROM customer
INNER JOIN address
ON address.address_id = customer.address_id
INNER JOIN city
ON city.city_id = address.city_id
INNER JOIN country
ON country.country_id = city.country_id
WHERE country = "Canada";

/*6*/
/*More prolific actor id*/
SELECT actor_id
FROM film_actor
GROUP BY actor_id
ORDER BY COUNT(film_id) DESC
LIMIT 1;

/*Movies of prolific actor*/
SELECT title
FROM film
WHERE film_id IN (
	SELECT film_id
	FROM film_actor
	WHERE actor_id = (
		SELECT actor_id
		FROM film_actor
		GROUP BY actor_id
		ORDER BY COUNT(film_id) DESC
		LIMIT 1));

/*7*/
/*Most profitable customer*/
SELECT customer_id
FROM payment
GROUP BY customer_id
ORDER BY SUM(amount) DESC
LIMIT 1;

/*Films rented by that customer*/
SELECT DISTINCT title
FROM film 
JOIN inventory 
ON film.film_id = inventory.film_id
JOIN rental 
ON inventory.inventory_id = rental.inventory_id
WHERE rental.customer_id = (
	SELECT customer_id
	FROM payment
	GROUP BY customer_id
	ORDER BY SUM(amount) DESC
	LIMIT 1
	);

/*8*/
SELECT customer_id, SUM(amount) AS total_amount_spent
FROM payment
GROUP BY customer_id
HAVING total_amount_spent > (
    SELECT AVG(total_spent)
    FROM (
        SELECT SUM(amount) AS total_spent
        FROM payment
        GROUP BY customer_id
    ) AS avg_table
);