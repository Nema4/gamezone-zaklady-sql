-- GameZone – procvičené dotazy SQL
-- Otevřete hotovou databázi GameZone.db v DB Browser for SQLite.
-- Alternativně spusťte databaze.sql v nové prázdné databázi.
-- Každý dotaz lze spustit samostatně.
-- Úlohy vycházejí z mých studijních cvičení, zápis byl sjednocen.

-- 01 | Zobrazit kompletní katalog (7 řádků).
SELECT *
FROM games;

-- 02 | Připravit ceník: pouze název a cena (7 řádků).
SELECT title, price
FROM games;

-- 03 | Najít všechny vyprodané hry (3 řádky).
SELECT *
FROM games
WHERE stock = 0;

-- 04 | Nabídka pro zákazníka s rozpočtem maximálně 399 Kč (5 řádků).
SELECT title, price
FROM games
WHERE price <= 399;

-- 05 | Výběr závodních her pro turnaj (3 řádky).
SELECT title, price
FROM games
WHERE genre = 'Racing';

-- 06 | Dražší vyprodané hry k opětovnému objednání (2 řádky).
SELECT title, price
FROM games
WHERE price > 400
AND stock = 0;

-- 07 | Kampaň: dobrodružné hry nebo hry levnější než 300 Kč (5 řádků).
SELECT title, genre, price
FROM games
WHERE genre = 'Adventure'
OR price < 300;

-- 08 | Dostupné hry od nejlevnější po nejdražší (4 řádky).
SELECT title, price
FROM games
WHERE stock > 0
ORDER BY price ASC;

-- 09 | Inventura: dostupné hry od největších zásob po nejmenší (4 řádky).
SELECT title, stock
FROM games
WHERE stock > 0
ORDER BY stock DESC;
