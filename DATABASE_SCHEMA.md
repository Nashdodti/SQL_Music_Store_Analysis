# Database Schema Documentation

## Overview
The Music Store database is designed to manage a digital music retail business, tracking artists, albums, tracks, customers, sales, and employee information.

## Entity Relationship Diagram (ERD)

```
┌─────────────┐
│   artist    │
│─────────────│
│ artist_id PK│─┐
│ name        │ │
└─────────────┘ │
                │ 1:N
                │
┌───────────────▼─┐
│     album       │
│─────────────────│
│ album_id PK     │─┐
│ title           │ │
│ artist_id FK    │ │
└─────────────────┘ │
                    │ 1:N
                    │
┌───────────────────▼─┐           ┌──────────────┐
│       track         │           │    genre     │
│─────────────────────│           │──────────────│
│ track_id PK         │─┐         │ genre_id PK  │◄─┐
│ name                │ │         │ name         │  │
│ album_id FK         │ │         └──────────────┘  │
│ media_type_id FK    │ │                           │
│ genre_id FK         │─┼───────────────────────────┘
│ composer            │ │
│ milliseconds        │ │         ┌────────────────┐
│ bytes               │ │         │  media_type    │
│ unit_price          │ │         │────────────────│
└─────────────────────┘ │         │ media_type_id  │◄─┐
          │             │         │ name           │  │
          │ N:M         │         └────────────────┘  │
          │             │                             │
┌─────────▼────────┐    │                             │
│ playlist_track   │    │                             │
│──────────────────│    │                             │
│ playlist_id PK,FK│◄─┐ │                             │
│ track_id PK,FK   │──┘ │                             │
└──────────────────┘    │                             │
          ▲             │                             │
          │             │                             │
┌─────────┴────────┐    │                             │
│    playlist      │    │                             │
│──────────────────│    │                             │
│ playlist_id PK   │    │                             │
│ name             │    │                             │
└──────────────────┘    │                             │
                        │ N:M                         │
                        │                             │
┌───────────────────────▼─┐                           │
│    invoice_line         │                           │
│─────────────────────────│                           │
│ invoice_line_id PK      │                           │
│ invoice_id FK           │◄─┐                        │
│ track_id FK             │──┘                        │
│ unit_price              │                           │
│ quantity                │                           │
└─────────────────────────┘                           │
          ▲                                           │
          │ 1:N                                       │
          │                                           │
┌─────────┴─────────┐                                 │
│     invoice       │                                 │
│───────────────────│                                 │
│ invoice_id PK     │                                 │
│ customer_id FK    │◄─┐                              │
│ invoice_date      │  │                              │
│ billing_address   │  │                              │
│ billing_city      │  │                              │
│ billing_state     │  │                              │
│ billing_country   │  │                              │
│ billing_postal_code│  │                              │
│ total             │  │                              │
└───────────────────┘  │ 1:N                         │
                       │                              │
┌──────────────────────▼┐                             │
│       customer        │                             │
│───────────────────────│                             │
│ customer_id PK        │                             │
│ first_name            │                             │
│ last_name             │                             │
│ company               │                             │
│ address               │                             │
│ city                  │                             │
│ state                 │                             │
│ country               │                             │
│ postal_code           │                             │
│ phone                 │                             │
│ fax                   │                             │
│ email                 │                             │
│ support_rep_id FK     │◄─┐                          │
└───────────────────────┘  │                          │
                           │ N:1                      │
                           │                          │
┌──────────────────────────▼┐                         │
│        employee           │                         │
│───────────────────────────│                         │
│ employee_id PK            │─┐                       │
│ last_name                 │ │                       │
│ first_name                │ │ Self-referencing      │
│ title                     │ │ (reports_to)          │
│ reports_to FK             │◄┘                       │
│ birth_date                │                         │
│ hire_date                 │                         │
│ address                   │                         │
│ city                      │                         │
│ state                     │                         │
│ country                   │                         │
│ postal_code               │                         │
│ phone                     │                         │
│ fax                       │                         │
│ email                     │                         │
└───────────────────────────┘
```

## Table Descriptions

### 1. artist
Stores information about music artists and bands.
- **Primary Key**: artist_id
- **Relationships**: One artist can have many albums

### 2. album
Contains album information linked to artists.
- **Primary Key**: album_id
- **Foreign Keys**: artist_id → artist(artist_id)
- **Relationships**: Each album belongs to one artist, contains many tracks

### 3. track
Individual songs/tracks with metadata.
- **Primary Key**: track_id
- **Foreign Keys**: 
  - album_id → album(album_id)
  - genre_id → genre(genre_id)
  - media_type_id → media_type(media_type_id)
- **Relationships**: 
  - Each track belongs to one album
  - Can be in multiple playlists (many-to-many)
  - Can be sold multiple times (via invoice_line)

### 4. genre
Music genre categories.
- **Primary Key**: genre_id
- **Relationships**: One genre can categorize many tracks

### 5. media_type
Format types (MP3, AAC, WAV, etc.).
- **Primary Key**: media_type_id
- **Relationships**: One media type can be used by many tracks

### 6. playlist
Curated collections of tracks.
- **Primary Key**: playlist_id
- **Relationships**: Many-to-many with tracks via playlist_track

### 7. playlist_track
Junction table for playlist-track many-to-many relationship.
- **Composite Primary Key**: (playlist_id, track_id)
- **Foreign Keys**:
  - playlist_id → playlist(playlist_id)
  - track_id → track(track_id)

### 8. employee
Staff and management information with hierarchical structure.
- **Primary Key**: employee_id
- **Foreign Keys**: reports_to → employee(employee_id) [Self-referencing]
- **Relationships**: 
  - Can manage multiple employees
  - Can support multiple customers

### 9. customer
Customer information and contact details.
- **Primary Key**: customer_id
- **Foreign Keys**: support_rep_id → employee(employee_id)
- **Relationships**: 
  - Each customer has one support representative
  - Can have multiple invoices

### 10. invoice
Sales transactions with billing information.
- **Primary Key**: invoice_id
- **Foreign Keys**: customer_id → customer(customer_id)
- **Relationships**: 
  - Each invoice belongs to one customer
  - Contains multiple line items

### 11. invoice_line
Individual items within an invoice.
- **Primary Key**: invoice_line_id
- **Foreign Keys**:
  - invoice_id → invoice(invoice_id)
  - track_id → track(track_id)
- **Relationships**: Each line item belongs to one invoice and references one track

## Key Relationships

### One-to-Many (1:N)
- artist → album
- album → track
- genre → track
- media_type → track
- employee → employee (hierarchical)
- employee → customer (support relationship)
- customer → invoice
- invoice → invoice_line
- playlist → playlist_track
- track → invoice_line

### Many-to-Many (N:M)
- playlist ↔ track (via playlist_track)

### Self-Referencing
- employee.reports_to → employee.employee_id (organizational hierarchy)

## Indexes

Performance optimization indexes are created on:
- album.artist_id
- track.album_id
- track.genre_id
- customer.support_rep_id
- invoice.customer_id
- invoice_line.invoice_id
- invoice_line.track_id
- employee.reports_to

## Data Integrity

### Cascade Rules
- Deleting an artist cascades to their albums
- Deleting an album cascades to its tracks
- Deleting a customer cascades to their invoices
- Deleting an invoice cascades to its line items
- Deleting a playlist/track cascades the playlist_track relationship

### Constraints
- All foreign keys enforce referential integrity
- NOT NULL constraints on essential fields (names, dates, prices)
- Positive values for quantities, prices, and durations

## Business Rules

1. **Artist-Album**: Every album must be associated with an artist
2. **Track-Album**: Tracks can optionally be associated with an album (singles)
3. **Customer-Employee**: Customers should have a support representative assigned
4. **Invoice Totals**: Invoice total should match sum of line items
5. **Track Pricing**: Track prices in invoice_line may differ from base track price (discounts/promotions)
6. **Employee Hierarchy**: Only one top-level manager (reports_to = NULL)

## Query Performance Tips

1. Use indexes when filtering by:
   - artist_id, album_id, genre_id, customer_id, employee_id
2. For date-based queries on invoices, consider adding index on invoice_date
3. For text searches, consider full-text indexes on name fields
4. Use EXPLAIN to analyze query execution plans
5. Avoid SELECT * in production; specify needed columns

## Sample Queries

### Basic Aggregations
```sql
-- Total sales by country
SELECT billing_country, SUM(total) 
FROM invoice 
GROUP BY billing_country;
```

### Joins
```sql
-- All tracks with artist and album info
SELECT t.name, al.title, ar.name
FROM track t
JOIN album al ON t.album_id = al.album_id
JOIN artist ar ON al.artist_id = ar.artist_id;
```

### Window Functions
```sql
-- Customer ranking by total spending
SELECT customer_id, 
       SUM(total) as total_spent,
       RANK() OVER (ORDER BY SUM(total) DESC) as rank
FROM invoice
GROUP BY customer_id;
```
