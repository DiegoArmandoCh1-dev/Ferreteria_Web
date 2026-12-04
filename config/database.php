

<?php
try {
    $pdo = new PDO(
        'mysql:host=localhost;port=3307;dbname=ferreteria_db;charset=utf8mb4',
        'root',
        'diego123',
        [
            PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
            PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC
        ]
    );

} catch (PDOException $e) {
    die('Error de conexión: ' . $e->getMessage());
}
