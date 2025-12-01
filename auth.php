<?php
session_start();
header('Content-Type: application/json');
header('Access-Control-Allow-Origin: *');
header('Access-Control-Allow-Methods: GET, POST');
header('Access-Control-Allow-Headers: Content-Type');

require_once 'config.php';

$method = $_SERVER['REQUEST_METHOD'];

// Login
if($method === 'POST') {
    $data = json_decode(file_get_contents('php://input'), true);
    
    $username = $data['username'] ?? '';
    $password = $data['password'] ?? '';
    
    if(empty($username) || empty($password)) {
        sendResponse([
            'success' => false,
            'message' => 'Username dan password harus diisi'
        ], 400);
    }
    
    try {
        $conn = getConnection();
        
        // Query user dari database
        $stmt = $conn->prepare("SELECT * FROM kasir_users WHERE username = ?");
        $stmt->execute([$username]);
        $user = $stmt->fetch();
        
        if($user && password_verify($password, $user['password'])) {
            // Login berhasil
            $_SESSION['user_id'] = $user['id'];
            $_SESSION['username'] = $user['username'];
            $_SESSION['role'] = $user['role'];
            $_SESSION['is_logged_in'] = true;
            
            sendResponse([
                'success' => true,
                'message' => 'Login berhasil',
                'user' => [
                    'id' => $user['id'],
                    'username' => $user['username'],
                    'nama' => $user['nama'],
                    'role' => $user['role']
                ]
            ]);
        } else {
            sendResponse([
                'success' => false,
                'message' => 'Username atau password salah'
            ], 401);
        }
    } catch(PDOException $e) {
        sendResponse([
            'success' => false,
            'message' => 'Terjadi kesalahan: ' . $e->getMessage()
        ], 500);
    }
}

// Logout
if($method === 'GET' && isset($_GET['action']) && $_GET['action'] === 'logout') {
    session_destroy();
    sendResponse([
        'success' => true,
        'message' => 'Logout berhasil'
    ]);
}

// Check Session
if($method === 'GET' && isset($_GET['action']) && $_GET['action'] === 'check') {
    if(isset($_SESSION['is_logged_in']) && $_SESSION['is_logged_in'] === true) {
        sendResponse([
            'success' => true,
            'is_logged_in' => true,
            'user' => [
                'username' => $_SESSION['username'],
                'role' => $_SESSION['role']
            ]
        ]);
    } else {
        sendResponse([
            'success' => false,
            'is_logged_in' => false
        ], 401);
    }
}
?>