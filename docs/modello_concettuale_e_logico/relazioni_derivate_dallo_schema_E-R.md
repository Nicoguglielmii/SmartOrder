# Schema Logico Relazionale
## Legenda delle Notazioni
* **$\underline{\text{attributo}}$** $\rightarrow$ Chiave Primaria (`PK`)
* ***attributo*** $\rightarrow$ Chiave Esterna (`FK`)
* **$\underline{\textit{attributo}}$** $\rightarrow$ Chiave Primaria e Chiave Esterna (`PK, FK`)

---

## 1. Tabelle Anagrafiche e di Base

* **Utenti** ($\underline{\text{codice\_utente}}$, username, nome, ruolo, password_hash, attivo)
* **Tavoli** ($\underline{\text{numero\_tavolo}}$, stato_tavolo)
* **Categorie** ($\underline{\text{codice\_categoria}}$, nome_categoria)

---

## 2. Tabelle Operative e Transazionali

* **Prodotti** ($\underline{\text{codice\_prodotto}}$, nome_prodotto, prezzo_listino, attivo, *codice_categoria*)
* **Comande** ($\underline{\text{codice\_comanda}}$, data_ora_comanda, stato_comanda, *codice_utente*, *numero_tavolo*)
* **Dettaglio_Comanda** ($\underline{\text{numero\_riga}}$, $\underline{\textit{codice\_comanda}}$, quantita, note, prezzo_applicato, *codice_prodotto*)
* **Pagamenti** ($\underline{\text{codice\_pagamento}}$, metodo_pagamento, data_ora_pagamento, importo_pagamento, *codice_comanda*)

`Dettaglio_Comanda` è un'entità debole: la sua chiave primaria è composta da `codice_comanda` (che è anche chiave esterna verso `Comande`) e `numero_riga`, il numero progressivo della riga all'interno della comanda (1, 2, 3...).

---

## 3. Riepilogo dei Vincoli di Integrità Referenziale (`FK`)

| Tabella di Partenza | Chiave Esterna (`FK`) | Tabella Referenziata | Chiave Primaria (`PK`) | Cardinalità |
| :--- | :--- | :--- | :--- | :---: |
| **Prodotti** | `codice_categoria` | **Categorie** | `codice_categoria` | $N : 1$ |
| **Comande** | `codice_utente` | **Utenti** | `codice_utente` | $N : 1$ |
| **Comande** | `numero_tavolo` | **Tavoli** | `numero_tavolo` | $N : 1$ |
| **Dettaglio_Comanda** | `codice_comanda` | **Comande** | `codice_comanda` | $N : 1$ |
| **Dettaglio_Comanda** | `codice_prodotto` | **Prodotti** | `codice_prodotto` | $N : 1$ |
| **Pagamenti** | `codice_comanda` | **Comande** | `codice_comanda` | $N : 1$ |

---

## 4. Domini e Vincoli sui Valori

| Attributo | Valori ammessi / vincolo |
| :--- | :--- |
| `Utenti.ruolo` | `admin`, `cameriere`, `bar` |
| `Utenti.username` | univoco |
| `Utenti.attivo`, `Prodotti.attivo` | booleano, default vero (disattivazione al posto della cancellazione) |
| `Tavoli.stato_tavolo` | `libero`, `occupato` |
| `Categorie.nome_categoria` | testo univoco (es. `alcolica`, `analcolica`, `cocktail`...) |
| `Prodotti.nome_prodotto` | univoco |
| `Prodotti.prezzo_listino` | $\geq 0$ |
| `Comande.stato_comanda` | `in attesa`, `in preparazione`, `pronto`, `consegnato`, `pagata` |
| `Dettaglio_Comanda.quantita` | $> 0$ |
| `Dettaglio_Comanda.prezzo_applicato` | $\geq 0$, copiato dal listino al momento dell'ordine |
| `Pagamenti.metodo_pagamento` | `contanti`, `carta` |
| `Pagamenti.importo_pagamento` | $> 0$ |

## 5. Dati Derivati (non memorizzati)

* **Totale di una comanda** $= \sum (\text{quantita} \times \text{prezzo\_applicato})$ sulle righe di `Dettaglio_Comanda`.
* **Comanda saldata** quando la somma degli `importo_pagamento` raggiunge il totale della comanda.
