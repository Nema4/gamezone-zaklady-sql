-- GameZone: fiktivní databáze herního obchodu.
-- Spouštějte v nové prázdné databázi SQLite.
-- Ceny jsou v Kč, skladové zásoby v kusech.

CREATE TABLE games (
    id INTEGER PRIMARY KEY,
    title TEXT NOT NULL,
    genre TEXT NOT NULL,
    price INTEGER NOT NULL,
    stock INTEGER NOT NULL
);

INSERT INTO games VALUES
    (1, 'Pixel Quest', 'Adventure', 399, 12),
    (2, 'Neon Drift', 'Racing', 599, 0),
    (3, 'Dungeon Dice', 'Adventure', 299, 7),
    (4, 'Cosmic Kart', 'Racing', 399, 4),
    (5, 'Shadow Vault', 'Adventure', 599, 0),
    (6, 'Moon Bakery', 'Simulation', 199, 15),
    (7, 'Turbo Cat', 'Racing', 249, 0);
