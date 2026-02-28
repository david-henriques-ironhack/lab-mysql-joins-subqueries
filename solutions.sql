-- Add you solution queries below:
USE sakila;
/* 1. How many copies of the film Hunchback Impossible exist in the inventory system? */
SELECT 
	title,
    COUNT(inventory_id) AS copies
FROM film
INNER JOIN inventory
	ON film.film_id = inventory.film_id
WHERE title = 'Hunchback Impossible'
GROUP BY title;

/* 2. List all films whose length is longer than the average of all the films. */
SELECT
	film_id,
    title,
    length
FROM film
WHERE length > (
	SELECT AVG(length)
    FROM film
);
/* 3. Use subqueries to display all actors who appear in the film Alone Trip. */
SELECT * FROM film_actor;
SELECT * FROM film;
SELECT * FROM actor;

SELECT 
	a.actor_id,
    a.first_name,
    a.last_name
FROM actor a
JOIN film_actor fa 
    ON a.actor_id = fa.actor_id
JOIN film f 
    ON fa.film_id = f.film_id
WHERE f.title = 'Alone Trip';
    
/* 4. Sales have been lagging among young families, and you wish to target all family movies for a promotion. 
Identify all movies categorized as family films. */

SELECT * FROM category; #category_id
SELECT * FROM film_category; #film_id and category_id 
SELECT * FROM film; #film_id and title

SELECT
	f.film_id,
    f.title
FROM film f
JOIN film_category fc
	ON f.film_id = fc.film_id
JOIN category c
	ON fc.category_id = c.category_id
WHERE c.category_id = 8;


/* 5. Get name and email from customers from Canada using subqueries. Do the same with joins. 
Note that to create a join, you will have to identify the correct tables with their primary keys and foreign keys, 
that will help you get the relevant information. */ 

SELECT * FROM customer; 
SELECT * FROM address;
SELECT * FROM city; 
SELECT * FROM country;

-- using subqueries
SELECT 
	c.first_name, 
    c.last_name, 
    c.email
FROM customer c
 WHERE c.address_id IN(
	SELECT a.address_id 
    FROM address a
    WHERE a.city_id IN(
		SELECT ct.city_id
        FROM city ct
        WHERE ct.country_id IN(
			SELECT co.country_id
            FROM country co
            WHERE co.country = 'Canada'
            )
		)
	);
    
-- using join
SELECT 
	c.first_name, 
    c.last_name, 
    c.email
FROM customer c
JOIN address a
	ON c.address_id = a.address_id
JOIN city ct
	ON a.city_id = ct.city_id
JOIN country co
	ON ct.country_id = co.country_id
    WHERE co.country = 'Canada';


/* 6. Which are films starred by the most prolific actor? 
Most prolific actor is defined as the actor that has acted in the most number of films. 
First you will have to find the most prolific actor and then use 
that actor_id to find the different films that he/she starred. */
SELECT * FROM actor;
SELECT * FROM film_actor;
SELECT * FROM film;

SELECT f.title 
FROM film f 
JOIN film_actor fa 
	ON f.film_id = fa.film_id 
WHERE fa.actor_id = (
	SELECT actor_id
    FROM film_actor
    GROUP BY actor_id
    ORDER BY actor_id DESC
    LIMIT 1
);

/* 7. Films rented by most profitable customer. 
You can use the customer table and payment table to find the most profitable customer 
ie the customer that has made the largest sum of payments */
SELECT * FROM payment;

SELECT 
	c.first_name, 
    c.last_name
FROM customer c
WHERE c.customer_id = (
	SELECT customer_id
	FROM payment
	GROUP BY customer_id
	ORDER BY SUM(amount) DESC
	LIMIT 1
);

	
/* 8. Get the client_id and the total_amount_spent 
of those clients who spent more than the average 
of the total_amount spent by each client.*/
SELECT AVG(amount)
FROM payment;

SELECT 
	customer_id,
    SUM(amount) AS total_amount_spent
FROM payment
GROUP BY customer_id
HAVING SUM(amount) > (
	SELECT AVG(amount)
    FROM payment
)
ORDER BY total_amount_spent DESC;