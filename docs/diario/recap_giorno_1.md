# Recap giorno 1 del lavoro svolto su SmartOrder

## Impostazione del progetto

Il progetto è stato organizzato in fasi, partendo dalla progettazione del database per arrivare all'applicazione web. Si è scelto di realizzare prima una versione semplificata ma completa, che copre il percorso dell'ordine dal tavolo al pagamento. Le funzioni più avanzate, come magazzino, statistiche e integrazione con servizi esterni, sono rimandate a una seconda versione.

## Progettazione del database

È stato realizzato lo schema E/R della prima versione, con sette entità: utenti, tavoli, categorie, prodotti, comande, dettagli delle comande e pagamenti. Lo schema è stato rivisto più volte, migliorando via via le relazioni tra le entità, i nomi di attributi e associazioni e le scelte di progetto.

Alcune scelte alla base dello schema:

- il totale di una comanda non viene salvato, ma calcolato dalle singole righe;
- nelle righe di ogni ordine si conserva il prezzo del momento, così i conti passati non cambiano se il menu viene aggiornato;
- le password vengono conservate in forma protetta;
- non si registrano dati di carte di pagamento, solo il metodo usato;
- la struttura dei pagamenti è già pronta per gestire in futuro i conti divisi.
