# Piano di lavoro SmartOrder

8 dicembre 2026

## Panoramica

La versione 1 di SmartOrder copre l'intero percorso dell'ordine, dal tavolo al pagamento, con 3 ruoli e 7 tabelle. Tutto il resto è rimandato alla versione 2.

- **Ruoli:** cameriere, bar, amministratore (la cassa è inclusa nell'amministratore).
- **Tabelle:** utenti, tavoli, categorie, prodotti, comande, dettagli delle comande, pagamenti.
- **Stack:** HTML, CSS, JavaScript, PHP, MySQL con PDO.
- **Metodo:** prima il flusso minimo che funziona (login, comanda, schermata bar, pagamento), poi le aggiunte.

## Le fasi della versione 1

Sei fasi, dalla preparazione alla rifinitura. La Fase 1 è in corso, con lo schema E/R già completo.

### Fase 0: Preparazione

- Repository GitHub, XAMPP (Apache, PHP, MySQL in locale) e struttura delle cartelle (`public`, `api`, `includes`, `assets`, `database`, `docs`).
- Primo commit con README e schema E/R.
- Stato: da confermare.

### Fase 1: Database

- Fatto: schema E/R con 7 entità, nomi e associazioni definiti.
- Da fare: conversione in tabelle (chiavi primarie ed esterne), tipi di dato, script SQL con `CREATE TABLE`, dati di prova, query di verifica con `JOIN`.
- Stato: in corso.

### Fase 2: Connessione e login

- File `db.php` con connessione PDO.
- Login con `password_hash()` e `password_verify()`, sessioni, 3 ruoli con una pagina per ruolo.
- Stato: da iniziare.

### Fase 3: Gestione amministratore

- CRUD su prodotti, categorie, tavoli e utenti.
- Si parte da una sola entità (i prodotti) e si replica lo schema sulle altre.
- Stato: da iniziare.

### Fase 4: Comande

- Il cameriere sceglie il tavolo e costruisce la comanda; salvataggio in comanda e dettaglio con una transazione PDO.
- Schermata del bar con i quattro stati (in attesa, in preparazione, pronto, consegnato), aggiornata con `fetch` e polling ogni pochi secondi.
- Stato: da iniziare.

### Fase 5: Cassa

- Conto del tavolo, registrazione del pagamento e chiusura, gestiti dall'amministratore.
- Stato: da iniziare.

### Fase 6: Rifinitura

- Grafica con Bootstrap, test con scenari reali, controllo della sicurezza (query parametrizzate, `htmlspecialchars`).
- Documentazione e presentazione.
- Stato: da iniziare.

## Versione 2

Le funzioni seguenti si aggiungono solo se avanza tempo, nell'ordine di priorità indicato. Nella documentazione scolastica vanno descritte come sviluppi futuri.

1. Magazzino: ingredienti, ricette, scarico automatico delle giacenze e avviso sotto scorta.
2. Integrazione con un'API esterna per importare le ricette delle bevande.
3. Statistiche e dashboard (incassi, prodotti più venduti).
4. Ruolo cassiere separato e pagamenti divisi.
5. Fornitori, costi fissi e registro delle attività.

## Calendario

Il piano dura circa 5-6 settimane. Con le vacanze di Natale in mezzo, le settimane effettive sono 5 e le vacanze servono da recupero.

| Settimana | Fasi | Contenuto |
| --- | --- | --- |
| 1 | 0 e 1 | Schema, tabelle, script SQL, dati di prova |
| 2 | 2 | Connessione PDO, login, sessioni, ruoli |
| 3 | 3 | CRUD amministratore |
| 4 | 4 | Comande, parte del cameriere |
| 5 | 4 e 5 | Comande, parte del bar, e cassa |
| 6 | 6 | Rifinitura e, se resta tempo, magazzino o API |

## Regole di lavoro

Ogni funzione completata finisce in un commit su Git, e per ogni fase si prova prima da soli.

- **Un commit per funzione**, con un messaggio chiaro (per esempio "aggiunto login con sessioni").
- **Prima si prova, poi si controlla:** il codice lo scrive lo studente, Claude indica cosa non va e perché, senza riscriverlo.
- **Se si è bloccati**, si chiede un esempio piccolo e generico da adattare.
- **Credenziali del database** mai su GitHub: file di configurazione separato e `.gitignore`.
- **Se il tempo stringe**, si taglia dalla versione 2, mai dalle Fasi 2 e 4.
