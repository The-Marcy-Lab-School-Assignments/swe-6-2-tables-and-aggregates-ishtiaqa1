-- create-and-seed.sql
-- Design and seed a table for ONE of the following scenarios:
--
--   A. A restaurant menu
--      Suggested columns: name, cuisine, price, vegetarian, calories, available
--
--   B. A music library
--      Suggested columns: title, artist, genre, year, duration_seconds, streams
--
--   C. A gym class schedule
--      Suggested columns: class_name, instructor, day_of_week, capacity, enrolled, difficulty
--
--   D. A movie collection
--      Suggested columns: title, director, genre, year, runtime_minutes, rating
--
--   E. A bookstore inventory
--      Suggested columns: title, author, genre, price, pages, in_stock
--
-- Requirements:
--   [ ] Creates a new database with an appropriate name
--   [ ] Connects to the database after creating it
--   [ ] Creates a new table with an appropriate name
--   [ ] The seed file can be executed multiple times without causing errors related to the database and/or table already existing
--   [ ] The table has a primary key column with unique, auto-generated, and sequential values
--   [ ] The table has at least 5 additional columns beyond the primary key
--   [ ] The table has at least 3 different data types used
--   [ ] The table has at least one `NOT NULL` constraint
--   [ ] The table has at least one `DEFAULT` value
--   [ ] The table has at least one `UNIQUE` constraint
--   [ ] The table has at least 8 rows of seed data inserted

-- ============================================================
-- Step 1: Create the database
-- ============================================================

DROP DATABASE IF EXISTS movie_collection;
CREATE DATABASE movie_collection;
\c movie_collection;

-- ============================================================
-- Step 2: Create the table
-- ============================================================

CREATE TABLE IF NOT EXISTS movies (
    id              SERIAL          PRIMARY KEY,
    title           VARCHAR(255)    NOT NULL UNIQUE,
    director        VARCHAR(150)    NOT NULL,
    genre           VARCHAR(50)     NOT NULL,
    year            INTEGER         NOT NULL,
    runtime_minutes INTEGER         NOT NULL,
    rating          NUMERIC(3, 1)   NOT NULL DEFAULT 0.0,
    in_collection   BOOLEAN         NOT NULL DEFAULT TRUE
);

-- ============================================================
-- Step 3: Insert seed data (at least 8 rows)
-- ============================================================


INSERT INTO movies (title, director, genre, year, runtime_minutes, rating, in_collection)
VALUES
    ('The Godfather',           'Francis Ford Coppola',  'Crime',     1972, 175, 9.2, TRUE),
    ('Inception',               'Christopher Nolan',     'Sci-Fi',    2010, 148, 8.8, TRUE),
    ('Parasite',                'Bong Joon-ho',          'Thriller',  2019, 132, 8.5, TRUE),
    ('Spirited Away',           'Hayao Miyazaki',        'Animation', 2001, 125, 8.6, TRUE),
    ('The Dark Knight',         'Christopher Nolan',     'Action',    2008, 152, 9.0, TRUE),
    ('Eternal Sunshine of the Spotless Mind', 'Michel Gondry', 'Romance', 2004, 108, 8.3, TRUE),
    ('No Country for Old Men',  'Joel Coen',             'Crime',     2007, 122, 8.1, TRUE),
    ('Everything Everywhere All at Once', 'Daniel Kwan', 'Sci-Fi',   2022, 139, 7.8, TRUE),
    ('Amélie',                  'Jean-Pierre Jeunet',    'Romance',   2001, 122, 8.3, FALSE),
    ('Mad Max: Fury Road',      'George Miller',         'Action',    2015, 120, 8.1, TRUE)
ON CONFLICT (title) DO NOTHING;
