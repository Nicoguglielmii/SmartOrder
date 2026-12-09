# Recap giorno 2 del lavoro svolto su SmartOrder

## Dal modello E/R allo schema fisico (SQL)

A partire dallo schema E/R e dallo schema logico relazionale ([`relazioni_derivate_dallo_schema_E-R.md`](../modello_concettuale_e_logico/relazioni_derivate_dallo_schema_E-R.md)), è stato scritto lo script `schema.sql` per la creazione delle sette tabelle del database su MySQL: `Utenti`, `Tavoli`, `Categorie`, `Prodotti`, `Comande`, `Dettaglio_Comanda` e `Pagamenti`.

Durante la stesura dello script sono stati definiti i tipi di dato, le chiavi e i vincoli di integrità:

- utilizzo di `INT AUTO_INCREMENT PRIMARY KEY` per gli identificativi univoci e di `FOREIGN KEY ... REFERENCES` per tradurre le associazioni $1 : N$ tra le entità;
- scelta di campi `ENUM` mirati al dominio del cocktail bar (ruoli del personale, stato dei tavoli, stato della comanda, metodi di pagamento);
- utilizzo di `DECIMAL(6,2)` per prezzi e importi, evitando imprecisioni nei calcoli monetari;
- gestione automatica di data e ora con `DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP` e vincoli `NOT NULL` e `UNIQUE` sui campi essenziali;
- allineamento dell'ordine delle tabelle in `schema.sql` con il documento delle relazioni logiche e chiarimento della natura di entità debole di `Dettaglio_Comanda`.

## Documentazione e struttura del repository

È stata sistemata la documentazione dello schema E/R per il repository GitHub (`SmartOrder`):

- definite le regole di lettura dello schema E/R, delle cardinalità e del passaggio dalle entità alle tabelle;
- uniformato il nome `Dettaglio_Comanda` e il nome del file `schema_ER.svg` in tutti i documenti;
- organizzata la cartella `docs/` in `modello_concettuale_e_logico/` e `diario/`, con i link relativi corretti;
- aggiornati README (stato, licenza, struttura, installazione), piano di lavoro, schema logico e regole di lettura.

## Aggiornamento del diagramma E/R

Il diagramma (`SmartOrder.erdplus` e `schema_ER.svg`) è stato allineato allo script e ai documenti:

- aggiunto l'attributo `attivo` a `UTENTE` e `PRODOTTO`;
- rinominato `data_ora` in `data_ora_comanda`;
- `username` reso univoco;
- corrette le cardinalità minime: nelle associazioni `REGISTRA`, `EFFETTUA`, `RIFERISCE`, `APPARTIENE` e `COPRE` il lato N (rispettivamente `COMANDA`, `COMANDA`, `DETTAGLIO_COMANDA`, `PRODOTTO`, `PAGAMENTO`) è opzionale, mentre il lato "uno" resta obbligatorio; `CONTIENE` resta obbligatoria da entrambi i lati;
- nella legenda dello SVG è stata aggiunta la notazione "Zero o molti".