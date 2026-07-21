# Create a new database for the project
CREATE DATABASE video_game_analysis;

# Select the database
USE video_game_analysis;

# Create games table to store game metadata
CREATE TABLE games (
    title TEXT,
    release_date VARCHAR(50),
    team LONGTEXT,
    rating FLOAT,
    times_listed VARCHAR(50),
    number_of_reviews VARCHAR(50),
    genres LONGTEXT,
    plays DOUBLE,
    playing DOUBLE,
    backlogs DOUBLE,
    wishlist DOUBLE
);

# Check for any warnings after table creation
show warnings;

# Verify total records loaded into games table
SELECT COUNT(*) AS total_games
FROM games;

# Remove existing vgsales table if it already exists
DROP TABLE IF EXISTS vgsales;

# Create vgsales table to store sales information
CREATE TABLE vgsales (
    rank_id INT,
    name VARCHAR(255),
    platform VARCHAR(50),
    year FLOAT,
    genre VARCHAR(100),
    publisher VARCHAR(255),
    na_sales FLOAT,
    eu_sales FLOAT,
    jp_sales FLOAT,
    other_sales FLOAT,
    global_sales FLOAT
);

# Verify total records loaded into vgsales table
SELECT COUNT(*) FROM vgsales;

#  Add primary key to games table
ALTER TABLE games
ADD COLUMN game_id INT AUTO_INCREMENT PRIMARY KEY;

# Add primary key to vgsales table
ALTER TABLE vgsales
ADD COLUMN sale_id INT AUTO_INCREMENT PRIMARY KEY;

# Create bridge table to establish relationships
CREATE TABLE merged_information (
    merged_id INT AUTO_INCREMENT PRIMARY KEY,
    game_id INT,
    sale_id INT,

    FOREIGN KEY (game_id)
        REFERENCES games(game_id),

    FOREIGN KEY (sale_id)
        REFERENCES vgsales(sale_id)
);

# Display table structures
DESCRIBE games;
DESCRIBE vgsales;
DESCRIBE merged_information;
# Check database user information
select user();

# Check MySQL server port
SELECT @@port;

# Display current login user details
SELECT USER(), CURRENT_USER();

# Check current records in bridge table
SELECT COUNT(*) 
FROM merged_information;

# Find matching game titles between datasets
SELECT COUNT(*) AS matching_titles
FROM games g
INNER JOIN vgsales v
ON LOWER(TRIM(g.title)) = LOWER(TRIM(v.name));

# Insert matching records into bridge table
INSERT INTO merged_information (game_id, sale_id)
SELECT
    g.game_id,
    v.sale_id
FROM games g
INNER JOIN vgsales v
ON LOWER(TRIM(g.title)) = LOWER(TRIM(v.name));

# Verify records inserted into bridge table
SELECT COUNT(*) FROM merged_information;

# Preview merged data relationships
SELECT * 
FROM merged_information
LIMIT 5;