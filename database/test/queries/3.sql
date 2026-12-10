SELECT
    Pagamenti.codice_comanda,
    SUM(Pagamenti.importo_pagamento) AS totale_pagato
FROM Pagamenti
GROUP BY
    Pagamenti.codice_comanda
ORDER BY
    Pagamenti.codice_comanda;