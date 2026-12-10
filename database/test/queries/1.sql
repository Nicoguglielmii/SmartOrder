SELECT
    Comande.codice_comanda,
    Comande.numero_tavolo,
    Comande.stato_comanda,
    SUM(Dettaglio_Comanda.quantita * Dettaglio_Comanda.prezzo_applicato) AS totale_comanda
FROM Comande
INNER JOIN Dettaglio_Comanda
    ON Dettaglio_Comanda.codice_comanda = Comande.codice_comanda
GROUP BY
    Comande.codice_comanda,
    Comande.numero_tavolo,
    Comande.stato_comanda
ORDER BY Comande.codice_comanda;