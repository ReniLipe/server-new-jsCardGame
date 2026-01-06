-- SELEZIONA IL TUO DATABASE
USE sql7813505;

-- =======================================================
-- 1. PULIZIA TOTALE (Svuota tutto prima di riempire)
-- =======================================================
SET FOREIGN_KEY_CHECKS = 0; -- Disattiva controlli sicurezza momentaneamente
TRUNCATE TABLE deck_composition;
TRUNCATE TABLE user_collection;
TRUNCATE TABLE decks;
TRUNCATE TABLE cards;
TRUNCATE TABLE users;
SET FOREIGN_KEY_CHECKS = 1; -- Riattiva controlli

-- =======================================================
-- 2. INSERIMENTO 40 CARTE
-- =======================================================
INSERT INTO cards (name, card_type, mana_cost, attack, health, description) VALUES 
-- TERRE
('Foresta Antica', 'LAND', 0, 0, 0, 'Fornisce Mana Verde.'),
('Montagna Rossa', 'LAND', 0, 0, 0, 'Fornisce Mana Rosso.'),
('Isola Perduta', 'LAND', 0, 0, 0, 'Fornisce Mana Blu.'),
('Palude Nera', 'LAND', 0, 0, 0, 'Fornisce Mana Nero.'),
('Tempio Sacro', 'LAND', 0, 0, 0, 'Fornisce Mana Bianco.'),

-- MINIONS COSTO BASSO
('Goblin Esploratore', 'MINION', 1, 1, 1, 'Veloce e fastidioso.'),
('Lupo Grigio', 'MINION', 1, 2, 1, 'Attacca in branco.'),
('Scudiero Fedele', 'MINION', 1, 1, 3, 'Ottima difesa iniziale.'),
('Elfo Arciere', 'MINION', 2, 3, 1, 'Colpisce da lontano.'),
('Ragno Gigante', 'MINION', 2, 2, 3, 'Tesse ragnatele.'),
('Slime Acido', 'MINION', 2, 1, 4, 'Difficile da uccidere.'),
('Spadaccino Reale', 'MINION', 2, 3, 2, 'Addestrato al combattimento.'),

-- MINIONS COSTO MEDIO
('Orco Guerriero', 'MINION', 3, 4, 3, 'Brutale forza fisica.'),
('Mago del Fuoco', 'MINION', 3, 3, 2, 'I suoi attacchi bruciano.'),
('Cavaliere Bardato', 'MINION', 4, 3, 5, 'Armatura pesante.'),
('Grifone', 'MINION', 4, 4, 4, 'Domina i cieli.'),
('Negromante', 'MINION', 4, 2, 4, 'Evoca i morti.'),
('Cacciatore di Teste', 'MINION', 3, 5, 2, 'Alto attacco, bassa difesa.'),
('Golem di Argilla', 'MINION', 4, 2, 6, 'Un muro vivente.'),

-- MINIONS COSTO ALTO (BOSS)
('Drago Rosso', 'MINION', 6, 7, 6, 'Il re delle montagne.'),
('Leviatano', 'MINION', 7, 6, 9, 'Mostro degli abissi.'),
('Gigante di Pietra', 'MINION', 6, 5, 8, 'Lento ma inarrestabile.'),
('Angelo Custode', 'MINION', 5, 5, 5, 'Protegge gli alleati.'),
('Demone del Pozzo', 'MINION', 8, 8, 8, 'Distruzione pura.'),

-- SPELLS (MAGIE)
('Palla di Fuoco', 'SPELL', 2, 0, 0, 'Infligge 3 danni.'),
('Guarigione Rapida', 'SPELL', 1, 0, 0, 'Cura 4 punti vita.'),
('Congelamento', 'SPELL', 3, 0, 0, 'Blocca un nemico.'),
('Forza del Toro', 'SPELL', 2, 0, 0, '+3 Attacco a un minion.'),
('Scudo Divino', 'SPELL', 2, 0, 0, 'Rende invulnerabile per un turno.'),
('Fulmine', 'SPELL', 4, 0, 0, 'Infligge 5 danni.'),
('Risveglio dei Morti', 'SPELL', 5, 0, 0, 'Riporta in vita un minion.'),
('Pioggia di Frecce', 'SPELL', 3, 0, 0, '1 danno a tutti i nemici.'),
('Benedizione', 'SPELL', 1, 0, 0, '+1/+1 a tutti i tuoi minion.'),
('Maledizione', 'SPELL', 2, 0, 0, '-2 Attacco a un nemico.'),
('Esplosione Arcana', 'SPELL', 6, 0, 0, '10 danni diretti.'),
('Teletrasporto', 'SPELL', 2, 0, 0, 'Rimetti un minion in mano.'),
('Furia', 'SPELL', 3, 0, 0, 'Un minion attacca due volte.');

-- =======================================================
-- 3. SETUP UTENTE E MAZZO
-- =======================================================
INSERT INTO users (username, password) VALUES ('admin', 'admin');
INSERT INTO decks (user_id, name) VALUES (1, 'Mazzo Start');

-- =======================================================
-- 4. RIEMPIMENTO MAZZO (AUTOMATICO)
-- =======================================================

-- Mette 1 copia di TUTTE le carte nel mazzo
INSERT INTO deck_composition (deck_id, card_id) 
SELECT 1, id FROM cards;

-- Mette copie EXTRA delle Terre (per avere mana a sufficienza)
INSERT INTO deck_composition (deck_id, card_id) 
SELECT 1, id FROM cards WHERE card_type = 'LAND';
INSERT INTO deck_composition (deck_id, card_id) 
SELECT 1, id FROM cards WHERE card_type = 'LAND';user_collection