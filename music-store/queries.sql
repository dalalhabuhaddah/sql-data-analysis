-- Music store analysis (Chinook sample database, SQLite)
-- Dalal Abuhaddah

-- 1. Which cities bring in the most money?
SELECT c.City, ROUND(SUM(i.Total), 2) AS TotalInvoices
FROM Invoice i
JOIN Customer c ON c.CustomerId = i.CustomerId
GROUP BY c.City
ORDER BY TotalInvoices DESC, c.City
LIMIT 3;

-- 2. Who are the three highest-spending customers?
SELECT c.FirstName || ' ' || c.LastName AS Customer,
       ROUND(SUM(i.Total), 2) AS TotalSpent
FROM Customer c
JOIN Invoice i ON i.CustomerId = c.CustomerId
GROUP BY c.CustomerId
ORDER BY TotalSpent DESC, Customer
LIMIT 3;

-- 3. Which artists have the most rock tracks in the store?
SELECT ar.Name AS Artist, COUNT(t.TrackId) AS RockTracks
FROM Genre g
JOIN Track t   ON t.GenreId = g.GenreId
JOIN Album al  ON al.AlbumId = t.AlbumId
JOIN Artist ar ON ar.ArtistId = al.ArtistId
WHERE g.Name = 'Rock'
GROUP BY ar.ArtistId, ar.Name
ORDER BY RockTracks DESC, Artist
LIMIT 10;

-- 4. Who is the top customer in each country?
--    Customers who tie for first place are all shown.
WITH CustomerSpend AS (
    SELECT c.CustomerId, c.FirstName, c.LastName, c.Country,
           ROUND(SUM(i.Total), 2) AS TotalSpent
    FROM Customer c
    JOIN Invoice i ON i.CustomerId = c.CustomerId
    GROUP BY c.CustomerId, c.FirstName, c.LastName, c.Country
),
CountryMax AS (
    SELECT Country, MAX(TotalSpent) AS MaxSpent
    FROM CustomerSpend
    GROUP BY Country
)
SELECT cs.Country, cs.FirstName || ' ' || cs.LastName AS Customer, cs.TotalSpent
FROM CustomerSpend cs
JOIN CountryMax cm ON cm.Country = cs.Country AND cm.MaxSpent = cs.TotalSpent
ORDER BY cs.Country, Customer;
