# Generazione dell'hash delle password (`genera_hash.php`)
## Perché non si salva la password in chiaro

Nel database `Utenti` la colonna si chiama `password_hash` e non `password`: se qualcuno dovesse accedere al database o a un backup, non deve poter leggere le password in chiaro degli utenti.

In PHP si usa `password_hash()` per trasformare la password in una stringa protetta e, al momento del login, `password_verify()` per confrontare la password inserita dall'utente con l'hash salvato nel database.

## Codice di riferimento

```php
<?php
// Controlliamo che l'utente abbia passato la password da riga di comando
if ($argc < 2) {
    echo "Uso: php genera_hash.php <password>\n";
    exit(1);
}

$passwordChiaro = $argv[1];

// PASSWORD_DEFAULT usa l'algoritmo raccomandato dalla versione di PHP in uso
$hash = password_hash($passwordChiaro, PASSWORD_DEFAULT);

echo $hash . PHP_EOL;
```

## Come si usa

Da terminale, nella cartella `database/test/` (con XAMPP su Windows il PHP si trova in `C:\xampp\php\php.exe`):

```
php genera_hash.php miapassword
```

Lo script stampa l'hash da incollare nella colonna `password_hash` di `Utenti`. Ogni esecuzione produce un hash diverso, anche con la stessa password: è normale, perché `password_hash()` aggiunge un valore casuale (*salt*) e `password_verify()` riesce comunque a confrontarlo.

Le password di prova non vanno mai riutilizzate come password reali.
