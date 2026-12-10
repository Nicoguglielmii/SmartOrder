SELECT
    Prodotti.nome_prodotto,
    SUM(Dettaglio_Comanda.quantita) AS quantita_totale,
    SUM(Dettaglio_Comanda.quantita * Dettaglio_Comanda.prezzo_applicato) AS totale_prodotto
FROM Dettaglio_Comanda
INNER JOIN Prodotti
    ON Dettaglio_Comanda.codice_prodotto = Prodotti.codice_prodotto
GROUP BY
    Prodotti.nome_prodotto
ORDER BY
    quantita_totale DESC;
