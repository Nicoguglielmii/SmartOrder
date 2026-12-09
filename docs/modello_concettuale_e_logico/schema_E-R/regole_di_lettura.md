# Regole di lettura dello schema E/R — SmartOrder

Questo documento spiega come leggere il diagramma Entità-Relazione (`schema_ER.svg` / `SmartOrder.erdplus`) e collegarlo allo schema logico relazionale della **Versione 1**.

## 1. Elementi grafici del diagramma

- **Rettangolo semplice (entità regolare):** rappresenta un'entità autonoma con esistenza propria (`UTENTE`, `TAVOLO`, `CATEGORIA`, `PRODOTTO`, `COMANDA`, `PAGAMENTO`).
- **Rettangolo con doppio bordo (entità debole):** rappresenta un'entità che dipende da un'altra entità per esistenza e identificazione (`DETTAGLIO_COMANDA`, legata a `COMANDA` tramite la relazione `CONTIENE`).
- **Rombo (associazione / relazione):** indica il legame logico tra due entità e il verso della lettura (`REGISTRA`, `EFFETTUA`, `CONTIENE`, `RIFERISCE`, `APPARTIENE`, `COPRE`).
- **Ovali (attributi):** descrivono le proprietà dell'entità a cui sono collegati. Gli attributi sottolineati sono chiavi primarie; `numero_riga` è la chiave parziale dell'entità debole.

## 2. Come leggere le associazioni e le cardinalità

Ogni rombo collega due entità e si legge da sinistra a destra (o dall'alto verso il basso) usando il verbo della relazione e le cardinalità indicate sulle linee:

- **Partecipazione minima (`minCardinality`):** indica se ogni occorrenza dell'entità deve essere collegata ad almeno un'occorrenza dell'altra (partecipazione **obbligatoria**, che si traduce in chiave esterna `NOT NULL`) oppure può non esserlo (partecipazione **opzionale**).
- **Molteplicità (`maxCardinality`):** indica se un'occorrenza può associarsi a **una** (`1` / `One`) oppure a **più** (`N` / `Many`, zampa di gallina) occorrenze dell'altra entità.

### Lettura delle relazioni presenti in SmartOrder

Per ogni relazione sono indicate la cardinalità massima e, tra parentesi, la partecipazione minima di ciascun lato.

1. **`UTENTE` — `REGISTRA` — `COMANDA` ($1 : N$):** un utente (cameriere o amministratore) registra zero o più comande; ogni comanda è registrata da un solo utente (obbligatorio).
2. **`TAVOLO` — `EFFETTUA` — `COMANDA` ($1 : N$):** a un tavolo possono essere associate zero o più comande nel tempo; ogni comanda fa riferimento a un solo tavolo (obbligatorio).
3. **`COMANDA` — `CONTIENE` — `DETTAGLIO_COMANDA` ($1 : N$, entità debole):** una comanda contiene una o più righe di dettaglio; ogni riga appartiene a una sola comanda e non ha senso senza di essa. È identificata da `codice_comanda` + `numero_riga`.
4. **`PRODOTTO` — `RIFERISCE` — `DETTAGLIO_COMANDA` ($1 : N$):** un prodotto può comparire in zero o più righe di dettaglio di diverse comande; ogni riga fa riferimento a un solo prodotto (conservando `prezzo_applicato` al momento dell'ordine).
5. **`CATEGORIA` — `APPARTIENE` — `PRODOTTO` ($1 : N$):** una categoria (es. `alcolica`, `analcolica`) raggruppa zero o più prodotti; ogni prodotto appartiene a una sola categoria (obbligatorio).
6. **`COMANDA` — `COPRE` — `PAGAMENTO` ($1 : N$):** una comanda può avere zero o più pagamenti (nessuno finché non viene saldata; più di uno in caso di conti divisi); ogni pagamento si riferisce a una sola comanda (obbligatorio).

## 3. Dalla lettura E/R alle tabelle SQL (`schema.sql`)

- Le **entità** diventano **tabelle** (`Utenti`, `Tavoli`, `Categorie`, `Prodotti`, `Comande`, `Dettaglio_Comanda`, `Pagamenti`).
- Le **associazioni $1 : N$** si traducono inserendo la **chiave esterna (`FOREIGN KEY`)** nella tabella sul lato `N` (molteplicità *Many*) che punta alla chiave primaria (`PRIMARY KEY`) della tabella sul lato `1` (molteplicità *One*).
- L'**entità debole** `Dettaglio_Comanda` ha come chiave primaria la coppia (`codice_comanda`, `numero_riga`), dove `codice_comanda` è anche chiave esterna.
- I **totali delle comande** non sono salvati come attributi ridondanti: si ricavano sommando `quantita * prezzo_applicato` dalle righe di `Dettaglio_Comanda`.

## 4. Scelte di progetto non visibili nel diagramma

Alcune decisioni riguardano i valori degli attributi o il comportamento dell'applicazione, non la struttura:

- **Stati della comanda:** `in attesa`, `in preparazione`, `pronto`, `consegnato`, `pagata`.
- **Ruoli:** `admin`, `cameriere`, `bar` (la cassa è inclusa nell'admin).
- **Disattivazione invece di cancellazione:** `Utenti` e `Prodotti` hanno un campo `attivo`, per non perdere lo storico delle comande già registrate.
- **Pagamento per comanda:** il conto di un tavolo è l'insieme delle sue comande non ancora pagate; il conto unico per tavolo è previsto per la versione 2.
- **Numero di riga:** si calcola nell'applicazione (1, 2, 3...) dentro la transazione che salva la comanda.
