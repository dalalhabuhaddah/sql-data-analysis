-- Movie rental analysis (Sakila / DVD rental sample database, PostgreSQL)
-- Dalal Abuhaddah

-- 1. How often is each film rented, and which category is it in?
WITH rentals AS (
    SELECT f.title, c.name AS category, r.rental_id
    FROM film f
    JOIN film_category fc ON fc.film_id = f.film_id
    JOIN category c       ON c.category_id = fc.category_id
    JOIN inventory i      ON i.film_id = f.film_id
    JOIN rental r         ON r.inventory_id = i.inventory_id
)
SELECT title, category, COUNT(rental_id) AS rental_count
FROM rentals
GROUP BY title, category
ORDER BY rental_count DESC, title;

-- 2. Which film categories are rented most?
SELECT c.name AS category, COUNT(r.rental_id) AS rental_count
FROM category c
JOIN film_category fc ON fc.category_id = c.category_id
JOIN inventory i      ON i.film_id = fc.film_id
JOIN rental r         ON r.inventory_id = i.inventory_id
GROUP BY c.name
ORDER BY rental_count DESC;

-- 3. How are family-friendly films spread across rental-length quartiles?
--    film_id breaks ties, so the quartiles are the same on every run.
WITH family_films AS (
    SELECT f.film_id, f.title, c.name AS category, f.rental_duration,
           NTILE(4) OVER (ORDER BY f.rental_duration, f.film_id) AS quartile
    FROM film f
    JOIN film_category fc ON fc.film_id = f.film_id
    JOIN category c       ON c.category_id = fc.category_id
    WHERE c.name IN ('Animation', 'Children', 'Classics', 'Comedy', 'Family', 'Music')
)
SELECT category, quartile, COUNT(*) AS films
FROM family_films
GROUP BY category, quartile
ORDER BY category, quartile;

-- 4. How many rentals did each store handle per month?
SELECT DATE_PART('year', r.rental_date)  AS rental_year,
       DATE_PART('month', r.rental_date) AS rental_month,
       s.store_id,
       COUNT(*) AS rental_count
FROM rental r
JOIN staff s ON s.staff_id = r.staff_id
GROUP BY rental_year, rental_month, s.store_id
ORDER BY rental_year, rental_month, s.store_id;
