# SmartOrder

Gestionale web per cocktail bar, per digitalizzare la gestione delle comande e migliorare la comunicazione tra personale di sala e personale del bar.

> Progetto scolastico in sviluppo. Ispirato al funzionamento di Passepartout Comanda Smart.

## Perché nasce

Lavorando in un bar ho notato che spesso si creano incomprensioni tra chi prende le comande e chi le prepara: ordini comunicati in modo poco chiaro, prodotti dimenticati, dubbi sul tavolo di appartenenza. SmartOrder serve a ridurre questi errori e a rendere il servizio più veloce.

## Funzionalità

### Versione 1 (in sviluppo)

- Login con username e password e gestione dei ruoli
- **Cameriere**: selezione del tavolo, consultazione del menu, creazione della comanda con quantità e note, invio al bar, controllo dello stato
- **Bar**: visualizzazione delle nuove comande, aggiornamento dello stato (in attesa, in preparazione, pronto, consegnato)
- **Amministratore**: gestione di utenti, tavoli, categorie e prodotti; chiusura del conto e registrazione del pagamento

### Sviluppi futuri (versione 2)

- Magazzino: ingredienti, ricette, scarico automatico delle giacenze e avviso sotto scorta
- Integrazione con un'API esterna per importare informazioni sulle bevande
- Dashboard con statistiche (incassi, prodotti più richiesti, consumi)
- Ruolo cassiere separato e pagamenti divisi
- Gestione fornitori, costi fissi e log delle attività

## Tecnologie

| Livello | Tecnologie |
|---|---|
| Presentazione | HTML, CSS, JavaScript, Bootstrap |
| Applicativo | PHP |
| Dati | MySQL, accesso tramite PDO |
| Comunicazione | HTTP, Fetch, JSON |

Architettura a tre livelli: presentazione, applicazione, dati.

## Struttura del progetto

```
smartorder/
├── public/      pagine del gestionale
├── api/         script PHP chiamati con fetch
├── includes/    connessione al database e funzioni comuni
├── assets/      CSS, JavaScript, immagini
├── database/    script SQL
└── docs/        schema ER e documentazione
```

## Database

Tabelle della versione 1: `UTENTI`, `TAVOLI`, `CATEGORIE`, `PRODOTTI`, `COMANDE`, `DETTAGLIO_COMANDA`, `PAGAMENTI`.

Tabelle previste per la versione 2: `INGREDIENTI`, `RICETTE`, `MOVIMENTI_MAGAZZINO`, `FORNITORI`, `COSTI_FISSI`, `LOG_ATTIVITA`.

## Sicurezza

- Autenticazione con username e password
- Password salvate con hashing
- Permessi diversi in base al ruolo
- Query parametrizzate con PDO contro la SQL Injection

## Installazione in locale

1. Installa [XAMPP](https://www.apachefriends.org/) (Apache, PHP, MySQL).
2. Clona il repository dentro la cartella `htdocs`:
   ```
   git clone https://github.com/TUO-USERNAME/smartorder.git
   ```
3. Avvia Apache e MySQL dal pannello di XAMPP.
4. Crea il database importando `database/schema.sql` da phpMyAdmin.
5. Copia il file di configurazione di esempio e inserisci le tue credenziali:
   ```
   includes/config.example.php  ->  includes/config.php
   ```
6. Apri `http://localhost/smartorder/public/` nel browser.

## Stato del progetto

- [ ] Schema ER e database
- [ ] Connessione PDO, login e ruoli
- [ ] Gestione admin (prodotti, tavoli, categorie, utenti)
- [ ] Comande del cameriere
- [ ] Schermata del bar con stati
- [ ] Chiusura conto e pagamenti
- [ ] Rifinitura grafica e test
- [ ] Sviluppi futuri

## Autore

Progetto realizzato a scopo didattico.
