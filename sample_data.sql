-- Sample Data Insertion Script for Music Store Database
-- This script provides sample data for testing queries

USE music_store;

-- Insert sample genres
INSERT INTO genre (genre_id, name) VALUES
(1, 'Rock'),
(2, 'Jazz'),
(3, 'Metal'),
(4, 'Alternative & Punk'),
(5, 'Rock And Roll'),
(6, 'Blues'),
(7, 'Latin'),
(8, 'R&B/Soul'),
(9, 'Pop'),
(10, 'Soundtrack'),
(11, 'Hip Hop/Rap'),
(12, 'Electronica/Dance'),
(13, 'Classical'),
(14, 'Reggae'),
(15, 'World');

-- Insert sample media types
INSERT INTO media_type (media_type_id, name) VALUES
(1, 'MPEG audio file'),
(2, 'Protected AAC audio file'),
(3, 'Protected MPEG-4 video file'),
(4, 'Purchased AAC audio file'),
(5, 'AAC audio file');

-- Insert sample artists
INSERT INTO artist (artist_id, name) VALUES
(1, 'AC/DC'),
(2, 'Accept'),
(3, 'Aerosmith'),
(4, 'Alanis Morissette'),
(5, 'Alice In Chains'),
(6, 'Audioslave'),
(7, 'BackBeat'),
(8, 'Billy Cobham'),
(9, 'Black Label Society'),
(10, 'Black Sabbath'),
(11, 'Metallica'),
(12, 'Iron Maiden'),
(13, 'Led Zeppelin'),
(14, 'The Beatles'),
(15, 'Pink Floyd'),
(16, 'Queen'),
(17, 'The Rolling Stones'),
(18, 'U2'),
(19, 'Miles Davis'),
(20, 'Various Artists');

-- Insert sample albums
INSERT INTO album (album_id, title, artist_id) VALUES
(1, 'For Those About To Rock We Salute You', 1),
(2, 'Balls to the Wall', 2),
(3, 'Restless and Wild', 2),
(4, 'Let There Be Rock', 1),
(5, 'Big Ones', 3),
(6, 'Jagged Little Pill', 4),
(7, 'Facelift', 5),
(8, 'Audioslave', 6),
(9, 'BackBeat Soundtrack', 7),
(10, 'The Best Of Billy Cobham', 8),
(11, 'Alcohol Fueled Brewtality Live!!', 9),
(12, 'Black Sabbath', 10),
(13, 'Master of Puppets', 11),
(14, 'The Number of the Beast', 12),
(15, 'Physical Graffiti', 13),
(16, 'Abbey Road', 14),
(17, 'The Dark Side of the Moon', 15),
(18, 'A Night at the Opera', 16),
(19, 'Sticky Fingers', 17),
(20, 'The Joshua Tree', 18);

-- Insert sample tracks (subset)
INSERT INTO track (track_id, name, album_id, media_type_id, genre_id, composer, milliseconds, bytes, unit_price) VALUES
(1, 'For Those About To Rock (We Salute You)', 1, 1, 1, 'Angus Young, Malcolm Young, Brian Johnson', 343719, 11170334, 0.99),
(2, 'Put The Finger On You', 1, 1, 1, 'Angus Young, Malcolm Young, Brian Johnson', 205662, 6713451, 0.99),
(3, 'Inject The Venom', 1, 1, 1, 'Angus Young, Malcolm Young, Brian Johnson', 210834, 6852860, 0.99),
(4, 'Balls to the Wall', 2, 1, 1, NULL, 342562, 5510424, 0.99),
(5, 'Fast As a Shark', 3, 1, 1, 'F. Baltes, S. Kaufman, U. Dirkscneider & W. Hoffman', 230619, 3990994, 0.99),
(6, 'Restless and Wild', 3, 1, 1, 'F. Baltes, R.A. Smith-Diesel, S. Kaufman, U. Dirkscneider & W. Hoffman', 252051, 4331779, 0.99),
(7, 'Go Down', 4, 1, 1, 'AC/DC', 331180, 10847611, 0.99),
(8, 'Walk On Water', 5, 1, 1, 'Steven Tyler, Joe Perry, Jack Blades, Tommy Shaw', 295680, 9719579, 0.99),
(9, 'All I Really Want', 6, 1, 1, 'Alanis Morissette & Glenn Ballard', 284891, 9375567, 0.99),
(10, 'Man In The Box', 7, 1, 3, 'Jerry Cantrell, Layne Staley', 286641, 9310272, 0.99),
(11, 'Cochise', 8, 1, 1, 'Audioslave/Chris Cornell', 222380, 5339931, 0.99),
(12, 'Money', 7, 1, 3, 'Berry Oakley, Bill Berry, Peter Buck, Kurt Cobain', 282954, 4611728, 0.99),
(13, 'N.I.B.', 12, 1, 3, 'Bill Ward, Geezer Butler, Ozzy Osbourne, Tony Iommi', 367806, 5969467, 0.99),
(14, 'Master of Puppets', 13, 1, 3, 'Cliff Burton, James Hetfield, Kirk Hammett, Lars Ulrich', 515994, 8375314, 0.99),
(15, 'The Number of the Beast', 14, 1, 3, 'Steve Harris', 294493, 4777730, 0.99);

-- Insert sample employees
INSERT INTO employee (employee_id, last_name, first_name, title, reports_to, birth_date, hire_date, address, city, state, country, postal_code, phone, fax, email) VALUES
(1, 'Adams', 'Andrew', 'General Manager', NULL, '1962-02-18', '2002-08-14', '11120 Jasper Ave NW', 'Edmonton', 'AB', 'Canada', 'T5K 2N1', '+1 (780) 428-9482', '+1 (780) 428-3457', 'andrew@chinookcorp.com'),
(2, 'Edwards', 'Nancy', 'Sales Manager', 1, '1958-12-08', '2002-05-01', '825 8 Ave SW', 'Calgary', 'AB', 'Canada', 'T2P 2T3', '+1 (403) 262-3443', '+1 (403) 262-3322', 'nancy@chinookcorp.com'),
(3, 'Peacock', 'Jane', 'Sales Support Agent', 2, '1973-08-29', '2002-04-01', '1111 6 Ave SW', 'Calgary', 'AB', 'Canada', 'T2P 5M5', '+1 (403) 262-3443', '+1 (403) 262-6712', 'jane@chinookcorp.com'),
(4, 'Park', 'Margaret', 'Sales Support Agent', 2, '1947-09-19', '2003-05-03', '683 10 Street SW', 'Calgary', 'AB', 'Canada', 'T2P 5G3', '+1 (403) 263-4423', '+1 (403) 263-4289', 'margaret@chinookcorp.com'),
(5, 'Johnson', 'Steve', 'Sales Support Agent', 2, '1965-03-03', '2003-10-17', '7727B 41 Ave', 'Calgary', 'AB', 'Canada', 'T3B 1Y7', '1 (780) 836-9987', '1 (780) 836-9543', 'steve@chinookcorp.com');

-- Insert sample customers
INSERT INTO customer (customer_id, first_name, last_name, company, address, city, state, country, postal_code, phone, fax, email, support_rep_id) VALUES
(1, 'Luís', 'Gonçalves', 'Embraer - Empresa Brasileira de Aeronáutica S.A.', 'Av. Brigadeiro Faria Lima, 2170', 'São José dos Campos', 'SP', 'Brazil', '12227-000', '+55 (12) 3923-5555', '+55 (12) 3923-5566', 'luisg@embraer.com.br', 3),
(2, 'Leonie', 'Köhler', NULL, 'Theodor-Heuss-Straße 34', 'Stuttgart', NULL, 'Germany', '70174', '+49 0711 2842222', NULL, 'leonekohler@surfeu.de', 5),
(3, 'François', 'Tremblay', NULL, '1498 rue Bélanger', 'Montréal', 'QC', 'Canada', 'H2G 1A7', '+1 (514) 721-4711', NULL, 'ftremblay@gmail.com', 3),
(4, 'Bjørn', 'Hansen', NULL, 'Ullevålsveien 14', 'Oslo', NULL, 'Norway', '0171', '+47 22 44 22 22', NULL, 'bjorn.hansen@yahoo.no', 4),
(5, 'František', 'Wichterlová', 'JetBrains s.r.o.', 'Klanova 9/506', 'Prague', NULL, 'Czech Republic', '14700', '+420 2 4172 5555', '+420 2 4172 5555', 'frantisekw@jetbrains.com', 4),
(6, 'Helena', 'Holý', NULL, 'Rilská 3174/6', 'Prague', NULL, 'Czech Republic', '14300', '+420 2 4177 0449', NULL, 'hholy@gmail.com', 5),
(7, 'Astrid', 'Gruber', NULL, 'Rotenturmstraße 4, 1010 Innere Stadt', 'Vienne', NULL, 'Austria', '1010', '+43 01 5134505', NULL, 'astrid.gruber@apple.at', 5),
(8, 'Daan', 'Peeters', NULL, 'Grétrystraat 63', 'Brussels', NULL, 'Belgium', '1000', '+32 02 219 03 03', NULL, 'daan_peeters@apple.be', 4),
(9, 'Kara', 'Nielsen', NULL, 'Sønder Boulevard 51', 'Copenhagen', NULL, 'Denmark', '1720', '+453 3331 9991', NULL, 'kara.nielsen@jubii.dk', 4),
(10, 'Eduardo', 'Martins', 'Woodstock Discos', 'Rua Dr. Falcão Filho, 155', 'São Paulo', 'SP', 'Brazil', '01007-010', '+55 (11) 3033-5446', '+55 (11) 3033-4564', 'eduardo@woodstock.com.br', 4);

-- Insert sample invoices
INSERT INTO invoice (invoice_id, customer_id, invoice_date, billing_address, billing_city, billing_state, billing_country, billing_postal_code, total) VALUES
(1, 2, '2009-01-01', 'Theodor-Heuss-Straße 34', 'Stuttgart', NULL, 'Germany', '70174', 1.98),
(2, 4, '2009-01-02', 'Ullevålsveien 14', 'Oslo', NULL, 'Norway', '0171', 3.96),
(3, 8, '2009-01-03', 'Grétrystraat 63', 'Brussels', NULL, 'Belgium', '1000', 5.94),
(4, 1, '2009-01-06', 'Av. Brigadeiro Faria Lima, 2170', 'São José dos Campos', 'SP', 'Brazil', '12227-000', 8.91),
(5, 10, '2009-01-11', 'Rua Dr. Falcão Filho, 155', 'São Paulo', 'SP', 'Brazil', '01007-010', 13.86),
(6, 2, '2009-02-01', 'Theodor-Heuss-Straße 34', 'Stuttgart', NULL, 'Germany', '70174', 0.99),
(7, 3, '2009-02-01', '1498 rue Bélanger', 'Montréal', 'QC', 'Canada', 'H2G 1A7', 1.98),
(8, 5, '2009-02-02', 'Klanova 9/506', 'Prague', NULL, 'Czech Republic', '14700', 1.98),
(9, 6, '2009-02-03', 'Rilská 3174/6', 'Prague', NULL, 'Czech Republic', '14300', 3.96),
(10, 9, '2009-02-06', 'Sønder Boulevard 51', 'Copenhagen', NULL, 'Denmark', '1720', 5.94);

-- Insert sample invoice lines
INSERT INTO invoice_line (invoice_line_id, invoice_id, track_id, unit_price, quantity) VALUES
(1, 1, 2, 0.99, 1),
(2, 1, 4, 0.99, 1),
(3, 2, 6, 0.99, 1),
(4, 2, 8, 0.99, 1),
(5, 2, 10, 0.99, 1),
(6, 2, 12, 0.99, 1),
(7, 3, 14, 0.99, 1),
(8, 3, 1, 0.99, 1),
(9, 3, 3, 0.99, 1),
(10, 3, 5, 0.99, 1),
(11, 3, 7, 0.99, 1),
(12, 3, 9, 0.99, 1),
(13, 4, 11, 0.99, 1),
(14, 4, 13, 0.99, 1),
(15, 4, 15, 0.99, 1);

-- Insert sample playlists
INSERT INTO playlist (playlist_id, name) VALUES
(1, 'Music'),
(2, 'Movies'),
(3, 'TV Shows'),
(4, 'Audiobooks'),
(5, '90's Music'),
(6, 'Classical'),
(7, 'Rock Classics'),
(8, 'Jazz Favorites');

-- Insert sample playlist tracks
INSERT INTO playlist_track (playlist_id, track_id) VALUES
(1, 1),
(1, 2),
(1, 3),
(7, 1),
(7, 4),
(7, 7),
(7, 11),
(5, 9),
(5, 8);

-- Verify data insertion
SELECT 'Artists' AS table_name, COUNT(*) AS record_count FROM artist
UNION ALL
SELECT 'Albums', COUNT(*) FROM album
UNION ALL
SELECT 'Tracks', COUNT(*) FROM track
UNION ALL
SELECT 'Genres', COUNT(*) FROM genre
UNION ALL
SELECT 'Customers', COUNT(*) FROM customer
UNION ALL
SELECT 'Employees', COUNT(*) FROM employee
UNION ALL
SELECT 'Invoices', COUNT(*) FROM invoice
UNION ALL
SELECT 'Invoice Lines', COUNT(*) FROM invoice_line;

SELECT 'Sample data inserted successfully!' AS status;
