-- Add your solution queries below:
use sakila;

#1
select count(*) as copies
from inventory
join film on inventory.film_id = film.film_id
where film.title = "HUNCHBACK IMPOSSIBLE"; 

#2
select title
from film
where length > (select avg(length) from film);

#3
select first_name, last_name
from actor
where actor_id in ( select actor_id
					from film_actor
                    where film_id = (select film_id
                    from film
                    where title = "ALONE TRIP")
                    );
                    
#4
select title
from film
where film_id in (select film_id
				  from film_category
                  where category_id = (select category_id
									   from category
                                       where name = "Family")
);   

#5
select first_name, last_name, email
from customer
where address_id in (select address_id
					from address
					where city_id in (select city_id
						from city
						where country_id = (select country_id
							from country
							where country = "Canada"
						)
					)
);     

#using joins
select customer.first_name, customer.last_name, customer.email
from customer
join address on customer.address_id = address.address_id
join city on address.city_id = city.city_id
join country on city.country_id = country.country_id
where country.country = "Canada"; 

#6
select title
from film
where film_id in (select film_id
				  from film_actor
    where actor_id = (select actor_id
						from film_actor
						Group by actor_id
						Order by COUNT(*) desc
						limit 1
    )
); 

#7    
select distinct title
from film
join inventory on film.film_id = inventory.film_id
join rental on inventory.inventory_id = rental.inventory_id
where rental.customer_id = (select customer_id
    from payment
    group by customer_id
    order by sum(amount) desc
    limit 1
); 

#8
select customer_id, sum(amount) as total_amount_spent
from payment
group by customer_id
having sum(amount) > (select avg(total_spent)
    from (select sum(amount) as total_spent
        from payment
        group by customer_id
    ) as customer_totals
);     
                    

