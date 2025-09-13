--EASY SET 1
--Q1: who is the senior most employee based on job title?

select * from employee
order by levels desc
limit 1

--Q2: which contries have the most invoices?

select count(*) as c, billing_country
from invoice
group by billing_country
order by c desc

--Q3: what are top 3 values of total invoice?

select * from invoice
order by total desc
limit 3

--Q4: which city has the best customer? we would like to throw a promotional music festive in the city we made the most money?
--write a query that returs one city that has the highest sum of invoice  totals.
--return both the city name & sum of all invoice totals

select sum(total)as invoice_total,billing_city
from invoice
group by billing_city
order by invoice_total desc

--Q5: who is the best customer? the customer who has speend the most money will be declared the best customer.
--writw a query that returns the person who has spent the most money.

select customer.customer_id , customer.first_name, customer.last_name ,sum(invoice.total) as total
from customer
join invoice on
customer.customer_id = invoice.customer_id
group by customer.customer_id
order by total desc
limit 1

--SET2
--MODERATE

--Q1: write query to return the email, first name, last name , & genre of all rocks music listeners. 
--return your list orderd alphabetically by email stating with A

select distinct email,first_name, last_name
from customer
join invoice on customer.customer_id = invoice.customer_id
join invoice_line on invoice.invoice_id = invoice_line.invoice_id
where track_id in(
select track_id from track
join genre on track.genre_id = genre.genre_id
where genre.name like 'Rock'
)
order by email;

--Q2: lets invite the artists who have written the most rock music in our dataset.
--write a query that returns the artist name and total track count of the top 10 rocks bands?

select artist.artist_id, artist.name, count(artist.artist_id) as number_of_songs
from track
join album on album.album_id = track.album_id
join artist on artist.artist_id = album.artist_id
join genre on genre.genre_id = track.genre_id
where genre.name like 'Rock'
group by artist.artist_id
order by number_of_songs desc
limit 10;

--Q3: return all the track names that have a song length longer than the average song length.
--return the name and milliseconds for each track. Order by the song length with the longest song listed first.

select name,milliseconds 
from track
where milliseconds > (
select avg(milliseconds) as avg_track_length
from track)
order by milliseconds desc;

--SET3(ADVANCE)
--Q1: find how much amount spent by each customer on artists? writen a quere to return customer name, artist name and total spent?

with best_selling_artist as(
 select artist.artist_id as artist_id , artist.name as artist_name,
 sum(invoice_line.unit_price*invoice_line.quantity)as total_sales
 from invoice_line
 join track on track.track_id = invoice_line.track_id
 join album on album.album_id = track.album_id
 join artist on artist.artist_id = album.artist_id
 group by artist.artist_id , artist.name 
 order by total_sales desc
 limit 1
)

select c.customer_id, c.first_name, c.last_name, bsa.artist_name,
sum(il.unit_price*il.quantity) as amount_spent
from invoice i
join customer c on c.customer_id = i.customer_id
join invoice_line il on il.invoice_id = i.invoice_id
join track t on t.track_id = il.track_id
join album alb on alb.album_id = t.album_id
join best_selling_artist bsa on bsa.artist_id = alb.artist_id
GROUP BY c.customer_id, c.first_name, c.last_name, bsa.artist_name
order by amount_spent desc;

--Q2:  we want to find out the most popular music genre for each contry.
--we determine the ,most popular genre as the genre with the highest amount of purchases .
--write a query thar return each country along with the tp genre.
--for countries where the maximum number of purchases is shared return all genres.

WITH popular_genre AS (
    SELECT 
        COUNT(invoice_line.quantity) AS purchases,
        customer.country,
        genre.name AS genre_name,
        genre.genre_id,
        ROW_NUMBER() OVER (
            PARTITION BY customer.country 
            ORDER BY COUNT(invoice_line.quantity) DESC
        ) AS RowNo
    FROM invoice_line
    JOIN invoice ON invoice.invoice_id = invoice_line.invoice_id
    JOIN customer ON customer.customer_id = invoice.customer_id
    JOIN track ON track.track_id = invoice_line.track_id
    JOIN genre ON genre.genre_id = track.genre_id
    GROUP BY customer.country, genre.name, genre.genre_id
)
SELECT *
FROM popular_genre
WHERE RowNo = 1
ORDER BY country ASC, purchases DESC;

