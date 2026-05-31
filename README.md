# Music Distribution — Internal Dashboard

A simple internal tool to view track distribution and Q2 royalty revenue across stores.

## Stack

- PHP (built-in server, no frameworks)
- Vanilla JavaScript (no bundler, no npm)
- MySQL

## Setup

### 1. Import the database

Make sure MySQL is running locally, then:

```bash
mysql -u root -p < schema.sql
```

This creates the `music_dist` database, all tables, and loads seed data.

### 2. Configure the DB connection

The PHP files connect with:

```php
new mysqli("localhost", "root", "", "music_dist")
```

Edit `api/tracks.php` and `api/add_track.php` if your MySQL user or password differs.

### 3. Start the PHP built-in server

From the project root:

```bash
php -S localhost:8000
```

### 4. Open the app

Visit [http://localhost:8000](http://localhost:8000) in your browser.

## Project structure

```
music-dist/
├── schema.sql          # DB schema and seed data
├── index.html          # Frontend
├── app.js              # Frontend logic
├── api/
│   ├── tracks.php      # GET — returns all tracks with distribution data
│   └── add_track.php   # POST — inserts a new track
└── README.md
```

## Entities

| Table | Fields |
|---|---|
| `tracks` | id, title, artist_name, label_name |
| `stores` | id, name |
| `track_distributions` | id, track_id, store_id, revenue |
