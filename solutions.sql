-- Add you solution queries below:

/* Query 1
How many copies of the film Hunchback Impossible exist in the inventory system? */
SELECT title, COUNT(title)
FROM sakila.film
JOIN sakila.inventory
	ON sakila.film.film_id = sakila.inventory.film_id
WHERE title = "Hunchback Impossible";


/* Query 2
List all films whose length is longer than the average of all the films. */
SELECT title, length
FROM sakila.film
WHERE length > (
    SELECT AVG(length)
    FROM sakila.film
);

/* Query 3
Display all actors who appear in the film Alone Trip. */
SELECT sakila.actor.first_name, sakila.actor.last_name
FROM sakila.actor
JOIN sakila.film_actor
	ON sakila.actor.actor_id = sakila.film_actor.actor_id
WHERE sakila.film_actor.film_id = (
	SELECT sakila.film.film_id
	FROM sakila.film
	WHERE sakila.film.title = "Alone Trip"
);

/* Query 4
Identify all movies categorized as family films. */
SELECT sakila.film.title
FROM sakila.film
JOIN sakila.film_category
	ON sakila.film.film_id = sakila.film_category.film_id
JOIN sakila.category
	ON sakila.film_category.category_id = sakila.category.category_id
WHERE sakila.category.name = "Family";

/* Query 5a
Get name and email from customers from Canada using subquery. */
SELECT sakila.customer.first_name, sakila.customer.last_name, sakila.customer.email
FROM sakila.customer
WHERE sakila.customer.address_id IN (
	SELECT sakila.address.address_id
	FROM sakila.address
	WHERE sakila.address.city_id IN (
		SELECT sakila.city.city_id
		FROM sakila.city
		WHERE sakila.city.country_id = (
			SELECT sakila.country.country_id
			FROM sakila.country
			WHERE sakila.country.country = "Canada"
		)
	)
);

/* Query 5b
Get name and email from customers from Canada using JOINs. */
SELECT sakila.customer.first_name, sakila.customer.last_name, sakila.customer.email
FROM sakila.customer
JOIN sakila.address
	ON sakila.customer.address_id = sakila.address.address_id
JOIN sakila.city
	ON sakila.address.city_id = sakila.city.city_id
JOIN sakila.country
	ON sakila.city.country_id = sakila.country.country_id
WHERE sakila.country.country = "Canada";

/* Query 6
Which are films starred by the most prolific actor? */
SELECT sakila.film.title
FROM sakila.film
JOIN sakila.film_actor
	ON sakila.film.film_id = sakila.film_actor.film_id
WHERE sakila.film_actor.actor_id = (
	SELECT sakila.film_actor.actor_id
	FROM sakila.film_actor
	GROUP BY sakila.film_actor.actor_id
	ORDER BY COUNT(film_id) DESC
	LIMIT 1
);

/* Query 7
Films rented by most profitable customer. */
SELECT sakila.film.title
FROM sakila.payment
JOIN sakila.rental
	ON sakila.payment.rental_id = sakila.rental.rental_id
JOIN sakila.inventory
	ON sakila.rental.inventory_id = sakila.inventory.inventory_id
JOIN sakila.film
	ON sakila.inventory.film_id = sakila.film.film_id
WHERE sakila.payment.customer_id = (
	SELECT sakila.payment.customer_id
	FROM sakila.payment
	GROUP BY sakila.payment.customer_id
	ORDER BY SUM(sakila.payment.amount) DESC
	LIMIT 1
);

/* Query 8
Get the client_id and the total_amount_spent of those clients who spent more than the average of the total_amount spent by each client. */
SELECT sakila.payment.customer_id, SUM(sakila.payment.amount) AS total_amount_spent
FROM sakila.payment
GROUP BY sakila.payment.customer_id
HAVING total_amount_spent > (
	SELECT AVG(total_by_customer)
	FROM (
		SELECT SUM(sakila.payment.amount) AS total_by_customer
		FROM sakila.payment
		GROUP BY sakila.payment.customer_id
	) AS sub
);
