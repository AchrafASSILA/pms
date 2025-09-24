<?php

use Smarty\Smarty;
use Illuminate\Database\Capsule\Manager as Capsule;

require_once __DIR__ . '/vendor/autoload.php';

// ---------------------
// Smarty configuration
// ---------------------
$smarty = new Smarty();

$smarty->setTemplateDir(__DIR__ . '/templates/');
$smarty->setCompileDir(__DIR__ . '/templates_c/');
$smarty->setCacheDir(__DIR__ . '/cache/');
$smarty->setConfigDir(__DIR__ . '/configs/');

// ---------------------
// Eloquent ORM setup
// ---------------------
$capsule = new Capsule;

$capsule->addConnection([
    'driver'    => 'mysql',
    'host'      => 'db',
    'database'  => 'patient_db',
    'username'  => 'patient_user',
    'password'  => 'patient_pass',
    'charset'   => 'utf8',
    'collation' => 'utf8_unicode_ci',
    'prefix'    => '',
]);

// Make Eloquent globally available
$capsule->setAsGlobal();
$capsule->bootEloquent();
// var_dump($smarty);
// var_dump($capsule);
// exit 
