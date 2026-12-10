# Recap giorno 3 del lavoro svolto su SmartOrder

## Chiusura della Fase 1: dati di prova e query di verifica

Il database è stato provato con dei dati di esempio, per verificare che lo schema funzioni davvero. Nella cartella `database/test/` sono stati scritti:

- **`dati_di_prova.sql`:** tre utenti (uno per ruolo: `admin`, `cameriere1`, `bar1`), tre tavoli, tre categorie, tre prodotti (uno disattivato, per provare il campo `attivo`), tre comande in stati diversi (`in attesa`, `pronto`, `pagata`) con le relative righe e un pagamento;
- **tre query di verifica** con `INNER JOIN`, `SUM`, `GROUP BY` e `ORDER BY`: totale di ogni comanda (`1.sql`), quantità venduta e incasso per prodotto (`2.sql`), totale pagato per comanda (`3.sql`);
- **`genera_hash.php`:** script da riga di comando che usa `password_hash()` per creare gli hash da inserire in `Utenti.password_hash`. Le password non sono mai salvate in chiaro nel database.

## Appunti

È stata creata la cartella `docs/appunti/` con due documenti sugli argomenti imparati durante il lavoro:

- **`comandi_sql.md`:** `utf8mb4` e `COLLATE`, `ENGINE=InnoDB`, `ENUM`, differenza tra `FLOAT` e `DECIMAL`, vincolo `CHECK`, gestione di un'entità debole, `SUM`, `GROUP BY`, `ORDER BY`;
- **`hash_password_php.md`:** perché non si salvano le password in chiaro e come usare `password_hash()` e `password_verify()`.

## Documentazione

Aggiornati il README (struttura delle cartelle, sezione appunti, installazione con i dati di prova, Fase 1 completata) e il piano di lavoro.