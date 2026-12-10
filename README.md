# SmartOrder

Gestionale web per cocktail bar, per digitalizzare la gestione delle comande e migliorare la comunicazione tra personale di sala e personale del bar.

> Progetto scolastico in sviluppo. Ispirato al funzionamento di Passepartout Comanda Smart.

## Perché nasce

Lavorando in un bar ho notato che spesso si creano incomprensioni tra chi prende le comande e chi le prepara: ordini comunicati in modo poco chiaro, prodotti dimenticati, dubbi sul tavolo di appartenenza. SmartOrder serve a ridurre questi errori e a rendere il servizio più veloce.

## Funzionalità

### Versione 1 (in sviluppo)

- Login con username e password e gestione dei ruoli (`admin`, `cameriere`, `bar`)
- **Cameriere**: selezione del tavolo, consultazione del menu, creazione della comanda con quantità e note, invio al bar, controllo dello stato
- **Bar**: visualizzazione delle nuove comande, aggiornamento dello stato (in attesa, in preparazione, pronto, consegnato)
- **Amministratore**: gestione di utenti, tavoli, categorie e prodotti; chiusura del conto e registrazione del pagamento (la cassa è inclusa nel ruolo amministratore)

### Sviluppi futuri (versione 2)

- Magazzino: ingredienti, ricette, scarico automatico delle giacenze e avviso sotto scorta
- Integrazione con un'API esterna per importare informazioni sulle bevande
- Dashboard con statistiche (incassi, prodotti più richiesti, consumi)
- Ruolo cassiere separato, conto unico per tavolo e pagamenti divisi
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
│   ├── schema.sql
│   └── test/    dati di prova, query di verifica, genera_hash.php
└── docs/        documentazione
    ├── piano_di_lavoro.md
    ├── modello_concettuale_e_logico/   schema E/R, schema logico, regole di lettura
    ├── appunti/                        appunti su SQL e sull'hash delle password
    └── diario/                         recap giornalieri
```

## Database

Tabelle della versione 1: `Utenti`, `Tavoli`, `Categorie`, `Prodotti`, `Comande`, `Dettaglio_Comanda`, `Pagamenti`.

Scelte principali:

- il totale di una comanda non è salvato: si calcola sommando `quantita * prezzo_applicato` delle righe;
- ogni riga conserva il prezzo del momento (`prezzo_applicato`), così i conti passati non cambiano se il menu viene aggiornato;
- `Dettaglio_Comanda` è un'entità debole, identificata da `codice_comanda` e `numero_riga`;
- la comanda ha cinque stati: `in attesa`, `in preparazione`, `pronto`, `consegnato`, `pagata`;
- prodotti e utenti non si cancellano ma si disattivano (campo `attivo`), per non perdere lo storico;
- ogni pagamento si riferisce a una comanda; la struttura è già pronta per i pagamenti divisi;
- non si registrano dati di carte, solo il metodo di pagamento.

Per provare lo schema, in [`database/test/`](database/test/) ci sono i dati di prova (`dati_di_prova.sql`), tre query di verifica (`1.sql`, `2.sql`, `3.sql`) e lo script `genera_hash.php` per creare gli hash delle password.

Tabelle previste per la versione 2: `INGREDIENTI`, `RICETTE`, `MOVIMENTI_MAGAZZINO`, `FORNITORI`, `COSTI_FISSI`, `LOG_ATTIVITA`.

## Documentazione

Nella cartella [`docs/`](docs/) sono raccolti tutti i materiali di analisi, progettazione e avanzamento del progetto:

- **Progettazione del database** ([`docs/modello_concettuale_e_logico/`](docs/modello_concettuale_e_logico/)): schema E/R (`SmartOrder.erdplus`, `schema_ER.svg`), [schema logico relazionale](docs/modello_concettuale_e_logico/relazioni_derivate_dallo_schema_E-R.md) e [regole di lettura](docs/modello_concettuale_e_logico/regole_di_lettura.md).
- **Appunti** ([`docs/appunti/`](docs/appunti/)): [comandi e concetti SQL](docs/appunti/comandi_sql.md) e [generazione dell'hash delle password](docs/appunti/hash_password_php.md).
- **Pianificazione:** [piano di lavoro](docs/piano_di_lavoro.md).
- **Avanzamento** ([`docs/diario/`](docs/diario/)): recap giornalieri delle attività svolte.

## Sicurezza

- Autenticazione con username e password
- Password salvate con hashing (`password_hash()` / `password_verify()`)
- Permessi diversi in base al ruolo
- Query parametrizzate con PDO contro la SQL Injection
- Output escapato con `htmlspecialchars()` contro l'XSS

## Installazione in locale

1. Installa [XAMPP](https://www.apachefriends.org/) (Apache, PHP, MySQL).
2. Clona il repository dentro la cartella `htdocs`:
   ```
   git clone https://github.com/nicoguglielmii/smartorder.git
   ```
3. Avvia Apache e MySQL dal pannello di XAMPP.
4. Importa `database/schema.sql` da phpMyAdmin: lo script crea il database `smartorder` e le sue tabelle (attenzione: rilanciandolo le tabelle vengono ricreate e i dati cancellati).
5. (Facoltativo) Importa `database/test/dati_di_prova.sql` per avere dati di esempio. Gli utenti di prova sono `admin`, `cameriere1` e `bar1`; le password sono quelle con cui sono stati generati gli hash (per crearne di nuovi: `php database/test/genera_hash.php <password>`).
6. Copia il file di configurazione di esempio e inserisci le tue credenziali:
   ```
   includes/config.example.php  ->  includes/config.php
   ```
7. Apri `http://localhost/smartorder/public/` nel browser.

## Stato del progetto

| Fase | Attività | Stato |
| :--- | :--- | :---: |
| Fase 0 | Preparazione repository e struttura cartelle | ✅ Completata |
| Fase 1 | Schema ER e database (`schema.sql`, dati di prova, query di verifica) | ✅ Completata |
| Fase 2 | Connessione PDO, login e ruoli | ⏳ Da iniziare |
| Fase 3 | Gestione admin (prodotti, tavoli, categorie, utenti) | ⏳ Da iniziare |
| Fase 4 | Comande del cameriere e schermata bar | ⏳ Da iniziare |
| Fase 5 | Chiusura conto e pagamenti | ⏳ Da iniziare |
| Fase 6 | Rifinitura grafica e test | ⏳ Da iniziare |
| Versione 2 | Magazzino, API esterne, statistiche e ruoli aggiuntivi | ⏳ Sviluppi futuri |

## Licenza

Distribuito con licenza GNU General Public License v3.0. Vedi il file [`LICENSE`](LICENSE).

## Autore

Progetto realizzato a scopo didattico.
