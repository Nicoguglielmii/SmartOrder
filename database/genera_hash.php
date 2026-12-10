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