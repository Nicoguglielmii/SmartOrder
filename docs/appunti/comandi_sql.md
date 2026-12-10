# Comandi e concetti SQL imparati su SmartOrder

## 1. `CHARACTER SET utf8mb4` e `COLLATE utf8mb4_unicode_ci`

Quando si crea il database `smartorder`, queste due clausole definiscono come vengono codificati e confrontati i caratteri testuali:

* **`CHARACTER SET utf8mb4`:** indica il set di caratteri (codifica). `utf8mb4` supporta fino a 4 byte per carattere, quindi include tutti i caratteri Unicode standard, lettere accentate (come `à`, `è`, `ò`, `ù`), simboli e anche le emoji. Il vecchio `utf8` di MySQL era incompleto (fino a 3 byte).
* **`COLLATE utf8mb4_unicode_ci`:** indica le regole di ordinamento e confronto tra stringhe (per esempio durante `ORDER BY`, `WHERE` o vincoli `UNIQUE`). La sigla **`ci`** sta per *case-insensitive* (non distingue tra maiuscole e minuscole nel confronto standard, a seconda della regola).

In SmartOrder serve ad avere testi e nomi (come i nomi dei prodotti o delle categorie) gestiti in modo uniforme e senza problemi con accenti o caratteri speciali.

## 2. `ENGINE=InnoDB`

Su MySQL/MariaDB una tabella può usare diversi *storage engine* (motori di memorizzazione). In `schema.sql` tutte le tabelle usano `ENGINE=InnoDB`.

* **Integrità referenziale (`FOREIGN KEY`):** `InnoDB` supporta pienamente le chiavi esterne e i vincoli di integrità tra tabelle, essenziali per legare `Prodotti` a `Categorie`, `Comande` a `Utenti` e `Tavoli`, `Dettaglio_Comanda` a `Comande` e `Prodotti`, e `Pagamenti` a `Comande`.
* **Transazioni (`BEGIN` / `COMMIT` / `ROLLBACK`):** supporta le transazioni, fondamentali per operazioni multi-step come salvare una comanda insieme alle sue righe di dettaglio o aggiornare lo stato di un tavolo insieme alle comande.
* **Lock a livello di riga:** quando più utenti lavorano in contemporanea (camerieri, bar, cassa), `InnoDB` gestisce meglio la concorrenza rispetto a motori più vecchi come `MyISAM`.

## 3. Uso di `ENUM`

Il tipo `ENUM('valore1', 'valore2', ...)` definisce una colonna che può assumere **solo uno** tra i valori elencati (oppure `NULL`, se consentito).

In SmartOrder viene usato per vincolare campi con un insieme chiuso e ben preciso di stati o categorie:
* `Utenti.ruolo`: `'admin'`, `'cameriere'`, `'bar'`
* `Tavoli.stato_tavolo`: `'libero'`, `'occupato'`
* `Comande.stato_comanda`: `'in attesa'`, `'in preparazione'`, `'pronto'`, `'consegnato'`, `'pagata'`
* `Pagamenti.metodo_pagamento`: `'contanti'`, `'carta'`

**Vantaggio e attenzione:** impedisce a livello di database di inserire refusi o stati non previsti, ma se in futuro si aggiunge un valore (es. un nuovo ruolo nella versione 2) bisogna modificare la definizione della colonna con `ALTER TABLE`.

## 4. Differenza tra `FLOAT` e `DECIMAL`

Quando si trattano soldi (`prezzo_listino`, `prezzo_applicato`, `importo_pagamento`), non bisogna usare tipi in virgola mobile approssimata come `FLOAT` (o `DOUBLE`).

* **`FLOAT`:** rappresenta numeri in virgola mobile binaria (approssimazione). È utile in ambito scientifico o grafico dove conta l'intervallo/velocità e una piccolissima imprecisione è tollerabile, ma nei calcoli monetari può creare errori di arrotondamento (es. somme che non tornano al centesimo).
* **`DECIMAL(M, D)` (o `NUMERIC`):** rappresenta numeri a **virgola fissa esatta**, con `M` cifre totali e `D` cifre decimali. In `schema.sql` si usa `DECIMAL(6,2)` (fino a 4 cifre intere e 2 decimali, quindi fino a `9999.99`), così prezzi e importi in euro sono esatti.

## 5. Il vincolo `CHECK`

`CHECK (condizione)` impone che ogni riga inserita o aggiornata rispetti una condizione logica; se la condizione è falsa, il database rifiuta l'operazione con un errore.

Esempi in `schema.sql`:
* `prezzo_listino DECIMAL(6,2) NOT NULL CHECK (prezzo_listino >= 0)`: evita prezzi negativi.
* `quantita INT NOT NULL CHECK (quantita > 0)`: evita righe di comanda con quantità zero o negativa.
* `prezzo_applicato DECIMAL(6,2) NOT NULL CHECK (prezzo_applicato >= 0)`: evita prezzi applicati negativi.
* `importo_pagamento DECIMAL(6,2) NOT NULL CHECK (importo_pagamento > 0)`: evita pagamenti nulli o negativi.

*(Nota pratica: il supporto effettivo ai vincoli `CHECK` dipende dalla versione del server MySQL/MariaDB in uso, quindi andrà verificato anche con i test dei vincoli.)*

## 6. Come gestire un'entità debole (`Dettaglio_Comanda`)

Nel modello E/R, `Dettaglio_Comanda` è un'**entità debole** legata a `Comanda`: una riga d'ordine non ha senso da sola se non appartiene a una comanda precisa, e viene identificata all'interno di quella comanda tramite una chiave parziale (`numero_riga`).

Come si traduce nel database relazionale e in `schema.sql`:
1. **Chiave primaria composta:** `PRIMARY KEY (codice_comanda, numero_riga)`. In questo modo all'interno della stessa comanda `1` ci possono essere le righe `1, 2, 3...`, e anche la comanda `2` può avere le sue righe `1, 2, 3...` senza conflitti.
2. **Chiave esterna verso la tabella padre:** `codice_comanda` è sia parte della `PRIMARY KEY` sia `FOREIGN KEY REFERENCES Comande (codice_comanda)`, spesso con `ON DELETE CASCADE` (se viene eliminata una comanda, vengono eliminate anche le sue righe di dettaglio).
3. **Calcolo di `numero_riga`:** invece di affidarsi a un `AUTO_INCREMENT` globale su tutta la tabella, `numero_riga` viene calcolato in modo progressivo (`1, 2, 3...`) per la specifica comanda (ad esempio lato applicazione PHP dentro una transazione).
4. **Storico del prezzo (`prezzo_applicato`):** la riga salva il prezzo del momento copiato dal listino, così se in futuro cambia `Prodotti.prezzo_listino`, il totale delle comande passate (`SUM(quantita * prezzo_applicato)`) resta invariato.

## 7. Somma (`SUM`)

La funzione **`SUM(...)`** calcola la somma totale dei valori numerici (oppure del risultato di un'operazione matematica tra colonne) all'interno di un insieme di righe.

* **A cosa serve:** calcolare totali come l'importo complessivo di una comanda, le quantità vendute o il totale incassato.
* **Come si usa:** si scrive con il nome della colonna o dell'espressione tra parentesi tonde, **senza spazio** tra il nome della funzione e la parentesi aperta.
* **Esempio:**

```sql
SELECT
    SUM(Dettaglio_Comanda.quantita * Dettaglio_Comanda.prezzo_applicato) AS totale_comanda
FROM Dettaglio_Comanda;
```

In questo esempio, il database prende ogni riga della tabella `Dettaglio_Comanda`, moltiplica la quantità per il prezzo applicato e somma tutti i risultati in un unico valore complessivo.

---

## 8. Raggruppamento (`GROUP BY`)

La clausola **`GROUP BY`** riunisce in un unico gruppo tutte le righe che hanno gli stessi valori nelle colonne indicate.

* **A cosa serve:** applicare funzioni di calcolo come `SUM(...)` su ciascun gruppo separatamente (ad esempio per ogni singola comanda o per ogni singolo prodotto) invece che sull'intera tabella tutta insieme.
* **Regola importante:** quando usi `GROUP BY` insieme a funzioni come `SUM(...)`, le colonne non calcolate che mostri nella selezione (`SELECT`) devono corrispondere alle colonne indicate nel raggruppamento, così il database sa esattamente a quale gruppo appartiene ciascun risultato.
* **Attenzione pratica:** se raggruppi per troppe colonne (ad esempio anche per la quantità di una singola riga), le righe con quantità diverse restano separate; se invece raggruppi solo per il nome del prodotto, unisci tutte le righe di quel prodotto in un'unica riga riepilogativa.
* **Esempio:**

```sql
SELECT
    Comande.codice_comanda,
    SUM(Dettaglio_Comanda.quantita * Dettaglio_Comanda.prezzo_applicato) AS totale_comanda
FROM Comande
INNER JOIN Dettaglio_Comanda
    ON Dettaglio_Comanda.codice_comanda = Comande.codice_comanda
GROUP BY
    Comande.codice_comanda;
```

In questo modo ogni comanda ottiene il proprio totale calcolato separatamente dalle altre comande.

---

## 9. Ordinamento (`ORDER BY`)

La clausola **`ORDER BY`** stabilisce l'ordine in cui vengono mostrati i record del risultato finale.

* **A cosa serve:** leggere i dati in modo ordinato e prevedibile (ad esempio per codice della comanda, per nome del prodotto o per importo), poiché senza ordinamento il database non garantisce un ordine fisso tra un'esecuzione e l'altra.
* **Direzioni di ordinamento:**
  * `ASC` (crescente, dalla `A` alla `Z` oppure dal numero più piccolo al più grande): è il comportamento predefinito se non si specifica nulla.
  * `DESC` (decrescente, dalla `Z` alla `A` oppure dal numero più grande al più piccolo).
* **Esempio:**

```sql
SELECT
    Comande.codice_comanda,
    Comande.numero_tavolo
FROM Comande
ORDER BY
    Comande.codice_comanda ASC;
```

Qui le comande vengono ordinate partendo dal codice più basso (`1`, `2`, `3` e così via).

---