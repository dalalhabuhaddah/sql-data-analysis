# SQL data analysis: movie rentals and a music store

Eight business questions answered in SQL on two public sample databases. The queries use joins, common table expressions, aggregation and window functions.

Udacity Nanodegree projects, 2023 and 2024.

## Movie rentals (PostgreSQL)

Database: Sakila / DVD rental, 16,044 rentals. Queries: [movie-rentals/queries.sql](movie-rentals/queries.sql)

![Rentals by film category](images/movie-rentals.png)

| Question | Answer | Results |
| --- | --- | --- |
| Which films are rented most? | Bucket Brotherhood, 34 rentals | [CSV](movie-rentals/results/1_top_20_rented_films.csv) |
| Which categories are rented most? | Sports (1,179), then Animation (1,166) | [CSV](movie-rentals/results/2_rentals_per_category.csv) |
| How are family-friendly films spread across rental-length quartiles? | Animation has the most films in the shortest quartile (24), Family in the third (22) | [CSV](movie-rentals/results/3_family_films_by_quartile.csv) |
| Does one store rent more than the other? | No, the two stores stay close every month. July 2005 was the busiest | [CSV](movie-rentals/results/4_rentals_per_store_and_month.csv) |

## Music store (SQLite)

Database: Chinook, a fictional store with customers in 24 countries. Queries: [music-store/queries.sql](music-store/queries.sql)

![Rock tracks by artist](images/music-store.png)

| Question | Answer | Results |
| --- | --- | --- |
| Which city brings in the most money? | Prague, $90.24 | [CSV](music-store/results/1_top_cities.csv) |
| Who spends the most? | Helena Holý, $49.62 | [CSV](music-store/results/2_top_customers.csv) |
| Which artists have the most rock tracks? | Led Zeppelin (114), then U2 (112) | [CSV](music-store/results/3_top_rock_artists.csv) |
| Who is the top customer in each country? | 26 customers in 24 countries, because ties are kept | [CSV](music-store/results/4_top_customer_per_country.csv) |

## Run it yourself

1. Download [Chinook for SQLite](https://github.com/lerocha/chinook-database) and a PostgreSQL copy of the DVD rental database, such as [Pagila](https://github.com/devrimgunduz/pagila).
2. Open the matching `queries.sql` file and run the queries in order.

Pagila shifts the dates, so its years differ from the 2005 and 2006 dates in my results.
