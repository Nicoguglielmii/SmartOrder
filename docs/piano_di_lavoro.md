# Piano di lavoro SmartOrder

Ultimo aggiornamento: 10 dicembre 2026

## Panoramica

La versione 1 di SmartOrder copre l'intero percorso dell'ordine, dal tavolo al pagamento, con 3 ruoli e 7 tabelle. Tutto il resto è rimandato alla versione 2.

- **Ruoli:** `cameriere`, `bar`, `admin` (la cassa è inclusa nell'amministratore).
- **Tabelle:** `Utenti`, `Tavoli`, `Categorie`, `Prodotti`, `Comande`, `Dettaglio_Comanda`, `Pagamenti`.
- **Stack:** HTML, CSS, JavaScript, PHP, MySQL con PDO.
- **Metodo:** prima il flusso minimo che funziona (login, comanda, schermata bar, pagamento), poi le aggiunte.

## Decisioni di progetto

- **Pagamento per comanda:** ogni pagamento si riferisce a una comanda. Il "conto del tavolo" è l'insieme delle sue comande non ancora pagate, che la cassa salda una alla volta. Il conto unico per tavolo è rimandato alla versione 2.
- **Stati della comanda:** `in attesa`, `in preparazione`, `pronto`, `consegnato`, `pagata`. Una comanda è pagata quando la somma dei suoi pagamenti raggiunge il totale calcolato dalle righe.
- **Niente cancellazioni di dati storici:** prodotti e utenti si disattivano (`attivo`) invece di essere eliminati.
- **Stato del tavolo:** `libero` / `occupato`, aggiornato nella stessa transazione che modifica le comande.

## Le fasi della versione 1

### Fase 0: Preparazione

- Repository GitHub, XAMPP (Apache, PHP, MySQL in locale) e struttura delle cartelle (`public`, `api`, `includes`, `assets`, `database`, `docs`).
- Primo commit con README e schema E/R.
- Stato: completato.

### Fase 1: Database

- Fatto: schema E/R con 7 entità, schema logico relazionale, diagramma E/R aggiornato (`SmartOrder.erdplus`, `schema_ER.svg`), script `schema.sql` con tipi di dato, chiavi e vincoli, revisione dello schema (ruoli, stati della comanda, categorie, chiave di `Dettaglio_Comanda`, campo `attivo`).
- Fatto anche: dati di prova (`database/test/dati_di_prova.sql`), tre query di verifica con `JOIN`, `SUM` e `GROUP BY` (totale per comanda, quantità e totale per prodotto, totale pagato per comanda), script `genera_hash.php` per gli hash delle password, appunti su SQL e hash in `docs/appunti/`.
- Stato: completato.

### Fase 2: Connessione e login

- File `db.php` con connessione PDO.
- Login con `password_hash()` e `password_verify()`, sessioni, 3 ruoli con una pagina per ruolo.
- Stato: da iniziare.

### Fase 3: Gestione amministratore

- CRUD su prodotti, categorie, tavoli e utenti; eliminazione logica tramite il campo `attivo` dove previsto.
- Si parte da una sola entità (i prodotti) e si replica lo schema sulle altre.
- Stato: da iniziare.

### Fase 4: Comande

- Il cameriere sceglie il tavolo e costruisce la comanda; salvataggio in `Comande` e `Dettaglio_Comanda` con una transazione PDO (il `numero_riga` si calcola nel PHP: 1, 2, 3...). Il `prezzo_applicato` si copia dal listino al momento dell'ordine.
- Schermata del bar con i quattro stati operativi (in attesa, in preparazione, pronto, consegnato), aggiornata con `fetch` e polling ogni pochi secondi.
- Stato: da iniziare.

### Fase 5: Cassa

- Conto del tavolo (comande non pagate), registrazione del pagamento per comanda, passaggio della comanda a `pagata` e del tavolo a `libero` quando tutte le sue comande sono pagate. Tutto gestito dall'amministratore.
- Stato: da iniziare.

### Fase 6: Rifinitura

- Grafica con Bootstrap, test con scenari reali, controllo della sicurezza (query parametrizzate, `htmlspecialchars`).
- Stato: da iniziare.

## Versione 2

Le funzioni seguenti si aggiungono solo se avanza tempo, nell'ordine di priorità indicato.

1. Magazzino: ingredienti, ricette, scarico automatico delle giacenze e avviso sotto scorta.
2. Integrazione con un'API esterna per importare le ricette delle bevande.
3. Statistiche e dashboard (incassi, prodotti più venduti).
4. Ruolo cassiere separato, conto unico per tavolo e pagamenti divisi.
5. Fornitori, costi fissi e registro delle attività.

## Calendario

Il piano dura circa 5-6 settimane.

| Settimana | Fasi | Contenuto |
| --- | --- | --- |
| 1 | 0 e 1 | Schema, tabelle, script SQL, dati di prova |
| 2 | 2 | Connessione PDO, login, sessioni, ruoli |
| 3 | 3 | CRUD amministratore |
| 4 | 4 | Comande, parte del cameriere |
| 5 | 4 e 5 | Comande, parte del bar, e cassa |
| 6 | 6 | Rifinitura e, se resta tempo, magazzino o API |
