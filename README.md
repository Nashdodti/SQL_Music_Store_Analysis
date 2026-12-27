# Music store analysis in SQL

Eleven business questions about a digital music store, answered with SQL. The data covers 614 invoices from 59 customers, between 2017 and 2020.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="documentation/images/cities-dark.svg">
  <img src="documentation/images/cities-light.svg" alt="Total sales in the top five cities: Prague $273, Mountain View $169, London $166, Berlin $158, Paris $151" width="560">
</picture>

## What the data shows

- **Prague is the best city for a music festival.** Customers there spent $273, far ahead of second place.
- **The USA buys most often**, with 131 invoices. Canada comes next, with 76.
- **Rock wins almost everywhere.** It's the top genre in 23 of 24 countries, and all 59 customers have bought some.
- **Queen is the best-selling artist**, with $190 in sales. Led Zeppelin has the most rock songs in the store, 114.
- **The best customer is R Madhav** from the Czech Republic, who spent $144.54.

Every query and its result is on the [results page](documentation/SQL_Queries_and_Results.md).

## The questions

| Level | Questions |
|:--|:--|
| **Easy** | Most senior employee, countries with the most invoices, top three invoices, best city, best customer |
| **Moderate** | Everyone who listens to rock, top ten rock bands, songs longer than average |
| **Advanced** | Spending on the best-selling artist, top genre in each country, top customer in each country |

The last two are each solved in two ways, with a window function and with a recursive query.

## The database

Eleven linked tables cover customers, invoices, tracks, albums, artists, genres, playlists and employees.

![Diagram of the eleven tables and how they link](documentation/MusicDatabaseSchema.png)

## Run it

You need PostgreSQL. The database file is a backup, so load it with `pg_restore`:

```bash
createdb music_store
pg_restore --no-owner -d music_store sql/Music_Store_database.sql
```

Then open `sql/Music_Store_Query.sql` in pgAdmin and run the queries. The tables are also in `data/` as CSV files.

**Used:** PostgreSQL, joins, subqueries, CTEs, window functions, recursive queries.

This is a guided practice project. The questions, data and queries come from [Rishabh Mishra's](https://www.youtube.com/@RishabhMishraOfficial) SQL project.
