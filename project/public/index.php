<?php


session_start();

require_once __DIR__ . '/../config.php';
require_once __DIR__ . '/../src/controllers/PatientsController.php';
require_once __DIR__ . '/../src/controllers/DashboardController.php'; // example

// Register controllers
$controllers = [
    'patients'   => new PatientsController( $smarty),
    'dashboard'  => new DashboardController($smarty),
];

// Define routes: 'uri_pattern' => ['ControllerKey', 'method']
$routes = [
    'patients'              => ['patients', 'index'],
    'patients/create'       => ['patients', 'create'],
    'patients/edit/{id}'    => ['patients', 'edit'],
    'patients/delete/{id}'  => ['patients', 'delete'],
    // default page
    ''             => ['dashboard', 'index'],
];

// Get URI
$uri = trim(parse_url($_SERVER['REQUEST_URI'], PHP_URL_PATH), '/');

// Route dispatcher
$found = false;
foreach ($routes as $pattern => [$controllerKey, $method]) {
    // Replace {id} placeholder with regex
    $regex = '#^' . preg_replace('/\{id\}/', '(\d+)', $pattern) . '$#';

    if (preg_match($regex, $uri, $matches)) {
        $found = true;
        $controller = $controllers[$controllerKey];
        
        // Pass ID if exists
        if (isset($matches[1])) {
            $controller->$method($matches[1]);
        } else {
            $controller->$method();
        }
        break;
    }
}

if (!$found) {
    http_response_code(404);
    echo "<h1>404 - Page Not Found</h1>";
}
