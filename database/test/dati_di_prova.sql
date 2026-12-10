USE smartorder;

-- 1. Utenti (ruoli ammessi: 'admin', 'cameriere', 'bar')
INSERT INTO Utenti (username, nome, ruolo, password_hash, attivo) VALUES
    ('admin',      'Giulia', 'admin',     '$2y$10$cyIrEVFW0xtpFCp0FJ7PFun1ZFuvnx3D1202vhaBjDEDHSGOEhVR.',     TRUE),
    ('cameriere1', 'Marco',  'cameriere', '$2y$10$UPdYpNF6w35JEUwGlyp7je.Nww/XuRXgAvmKgfQaxWQkC9ZFU8.ly', TRUE),
    ('bar1',       'Luca',   'bar',       '$2y$10$z9vs.9DdaikNbJTJ5q7mJ.pNliTTearyk7EJAKao.9sxSBhR4rvtq',       TRUE);

-- 2. Tavoli (stati ammessi: 'libero', 'occupato')
INSERT INTO Tavoli (numero_tavolo, stato_tavolo) VALUES
    (1, 'libero'),     -- la sua comanda (3) e' gia' pagata
    (2, 'occupato'),   -- comanda 1 in attesa
    (3, 'occupato');   -- comanda 2 pronta, non ancora pagata

-- 3. Categorie
INSERT INTO Categorie (nome_categoria) VALUES
    ('Cocktail'),
    ('Analcolici'),
    ('Birre');

-- 4. Prodotti (1 = Cocktail, 2 = Analcolici, 3 = Birre)
INSERT INTO Prodotti (nome_prodotto, prezzo_listino, attivo, codice_categoria) VALUES
    ('Heineken',  3.00, TRUE,  3),
    ('Gin Tonic', 7.00, TRUE,  1),
    ('Coca cola', 2.00, FALSE, 2);

-- 5. Comande (a registrarle sono admin o cameriere, non il bar:
--    codice_utente 1 = admin, 2 = cameriere1)
INSERT INTO Comande (stato_comanda, codice_utente, numero_tavolo) VALUES
    ('in attesa', 2, 2),
    ('pronto',    2, 3),
    ('pagata',    1, 1);

-- 6. Dettaglio_Comanda
-- Comanda 1: 2 x Heineken (3.00) = 6.00
-- Comanda 2: 1 x Heineken (3.00) + 1 x Gin Tonic (7.00) = 10.00
-- Comanda 3: 1 x Gin Tonic (7.00) = 7.00
INSERT INTO Dettaglio_Comanda (codice_comanda, numero_riga, quantita, note, prezzo_applicato, codice_prodotto) VALUES
    (1, 1, 2, 'ben fredde',  3.00, 1),
    (2, 1, 1, NULL,          3.00, 1),
    (2, 2, 1, 'poco ghiaccio', 7.00, 2),
    (3, 1, 1, NULL,          7.00, 2);

-- 7. Pagamenti (saldo della comanda 3 da 7.00)
INSERT INTO Pagamenti (metodo_pagamento, importo_pagamento, codice_comanda) VALUES
    ('contanti', 7.00, 3);