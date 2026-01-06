-- NON ESEGUIRE 'CREATE DATABASE', USIAMO QUELLO CHE CI HANNO DATO
-- Sostituisci la riga sotto se necessario, ma di solito Workbench lo seleziona in automatico
USE sql7813505;  -- SE SERVE, METTI QUI IL NOME DEL DB CHE TI HA DATO IL SITO

-- 1. CREAZIONE TABELLE
DROP TABLE IF EXISTS user_collection;
DROP TABLE IF EXISTS deck_composition;
DROP TABLE IF EXISTS decks;
DROP TABLE IF EXISTS cards;
DROP TABLE IF EXISTS users;

CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL, 
    gold INT DEFAULT 100
);

CREATE TABLE cards (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    card_type ENUM('LAND', 'MINION', 'SPELL') NOT NULL, 
    mana_cost INT DEFAULT 0,
    attack INT DEFAULT 0,
    health INT DEFAULT 0,
    description VARCHAR(255)
);

CREATE TABLE decks (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    name VARCHAR(50),
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

CREATE TABLE deck_composition (
    deck_id INT,
    card_id INT,
    FOREIGN KEY (deck_id) REFERENCES decks(id) ON DELETE CASCADE,
    FOREIGN KEY (card_id) REFERENCES cards(id) ON DELETE CASCADE
);

CREATE TABLE user_collection (
    user_id INT,
    card_id INT,
    quantity INT DEFAULT 1,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (card_id) REFERENCES cards(id) ON DELETE CASCADE,
    PRIMARY KEY (user_id, card_id)
);

-- 2. INSERIMENTO CARTE (Copia qui tutto il blocco INSERT INTO cards che avevi prima...)
-- ... (incolla qui gli INSERT delle 40 carte che ti ho dato nel messaggio precedente) ...

-- Esempio breve per testare se non vuoi incollare tutto subito:
INSERT INTO cards (name, card_type, mana_cost, attack, health, description) VALUES 
('Foresta Antica', 'LAND', 0, 0, 0, 'Fornisce Mana Verde.'),
('Goblin', 'MINION', 1, 1, 1, 'Veloce.');

-- 3. UTENTE E MAZZO
INSERT INTO users (username, password) VALUES ('admin', 'admin');
INSERT INTO decks (user_id, name) VALUES (1, 'Mazzo Start');
INSERT INTO deck_composition (deck_id, card_id) SELECT 1, id FROM cards;