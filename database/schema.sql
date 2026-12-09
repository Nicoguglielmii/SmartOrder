-- SmartOrder - Schema del database (versione 1)

CREATE DATABASE IF NOT EXISTS smartorder
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;
USE smartorder;

-- Ordine inverso alle dipendenze, per poter rilanciare lo script
DROP TABLE IF EXISTS Pagamenti;
DROP TABLE IF EXISTS Dettaglio_Comanda;
DROP TABLE IF EXISTS Comande;
DROP TABLE IF EXISTS Prodotti;
DROP TABLE IF EXISTS Categorie;
DROP TABLE IF EXISTS Tavoli;
DROP TABLE IF EXISTS Utenti;

-- 1. Tabelle anagrafiche

CREATE TABLE Utenti (
    codice_utente INT AUTO_INCREMENT PRIMARY KEY,
    username      VARCHAR(30)  NOT NULL UNIQUE,
    nome          VARCHAR(30)  NOT NULL,
    ruolo         ENUM('admin', 'cameriere', 'bar') NOT NULL DEFAULT 'cameriere',
    password_hash VARCHAR(255) NOT NULL,
    attivo        BOOLEAN      NOT NULL DEFAULT TRUE
) ENGINE=InnoDB;

CREATE TABLE Tavoli (
    numero_tavolo INT PRIMARY KEY,
    stato_tavolo  ENUM('libero', 'occupato') NOT NULL DEFAULT 'libero'
) ENGINE=InnoDB;

CREATE TABLE Categorie (
    codice_categoria INT AUTO_INCREMENT PRIMARY KEY,
    nome_categoria   VARCHAR(30) NOT NULL UNIQUE
) ENGINE=InnoDB;

-- 2. Tabelle operative

CREATE TABLE Prodotti (
    codice_prodotto  INT AUTO_INCREMENT PRIMARY KEY,
    nome_prodotto    VARCHAR(50)  NOT NULL UNIQUE,
    prezzo_listino   DECIMAL(6,2) NOT NULL CHECK (prezzo_listino >= 0),
    attivo           BOOLEAN      NOT NULL DEFAULT TRUE,
    codice_categoria INT          NOT NULL,
    FOREIGN KEY (codice_categoria) REFERENCES Categorie (codice_categoria)
) ENGINE=InnoDB;

CREATE TABLE Comande (
    codice_comanda   INT AUTO_INCREMENT PRIMARY KEY,
    data_ora_comanda DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    stato_comanda    ENUM('in attesa', 'in preparazione', 'pronto', 'consegnato', 'pagata')
                     NOT NULL DEFAULT 'in attesa',
    codice_utente    INT NOT NULL,
    numero_tavolo    INT NOT NULL,
    FOREIGN KEY (codice_utente) REFERENCES Utenti (codice_utente),
    FOREIGN KEY (numero_tavolo) REFERENCES Tavoli (numero_tavolo)
) ENGINE=InnoDB;

-- Entita' debole: la riga e' identificata da (codice_comanda, numero_riga).
-- numero_riga (1, 2, 3...) va calcolato nel PHP dentro la transazione.
CREATE TABLE Dettaglio_Comanda (
    codice_comanda   INT NOT NULL,
    numero_riga      INT NOT NULL,
    quantita         INT NOT NULL CHECK (quantita > 0),
    note             VARCHAR(50),
    prezzo_applicato DECIMAL(6,2) NOT NULL CHECK (prezzo_applicato >= 0),
    codice_prodotto  INT NOT NULL,
    PRIMARY KEY (codice_comanda, numero_riga),
    FOREIGN KEY (codice_comanda)  REFERENCES Comande (codice_comanda) ON DELETE CASCADE,
    FOREIGN KEY (codice_prodotto) REFERENCES Prodotti (codice_prodotto)
) ENGINE=InnoDB;

CREATE TABLE Pagamenti (
    codice_pagamento   INT AUTO_INCREMENT PRIMARY KEY,
    metodo_pagamento   ENUM('contanti', 'carta') NOT NULL DEFAULT 'contanti',
    data_ora_pagamento DATETIME      NOT NULL DEFAULT CURRENT_TIMESTAMP,
    importo_pagamento  DECIMAL(6,2)  NOT NULL CHECK (importo_pagamento > 0),
    codice_comanda     INT NOT NULL,
    FOREIGN KEY (codice_comanda) REFERENCES Comande (codice_comanda)
) ENGINE=InnoDB;
