<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <title>PMS - Patient Management System</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome CDN for icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css">
    <!-- DataTables CSS -->
    <link rel="stylesheet" href="https://cdn.datatables.net/1.13.5/css/jquery.dataTables.min.css">
    <link rel="stylesheet" href="https://cdn.datatables.net/buttons/2.4.1/css/buttons.dataTables.min.css">

    <!-- jQuery -->
    <script src="https://code.jquery.com/jquery-3.7.0.min.js"></script>
    <!-- DataTables JS -->
    <script src="https://cdn.datatables.net/1.13.5/js/jquery.dataTables.min.js"></script>
    <!-- Buttons extension -->
    <script src="https://cdn.datatables.net/buttons/2.4.1/js/dataTables.buttons.min.js"></script>
    <script src="https://cdn.datatables.net/buttons/2.4.1/js/buttons.html5.min.js"></script>
    <script src="https://cdn.datatables.net/buttons/2.4.1/js/buttons.print.min.js"></script>
    <!-- PDF & Excel export dependencies -->
    <script src="https://cdnjs.cloudflare.com/ajax/libs/jszip/3.10.1/jszip.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/pdfmake/0.2.7/pdfmake.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/pdfmake/0.2.7/vfs_fonts.js"></script>

    <style>
        /* Sidebar */
        .main-sidebar {
            width: 15% !important;
            min-height: 100vh;
            background-color: #02a499 !important;
            padding-top: 20px;
            position: fixed;
        }

        .sidebar .nav-link {
            color: #fff;
            margin: 5px 0;
            display: flex;
            align-items: center;
            /* Icons and text on same line */
        }

        .sidebar .nav-link i {
            margin-right: 10px;
            /* space between icon and text */
            font-size: 18px;
        }

        .sidebar .nav-link:hover {
            background-color: #029f8c;
            border-radius: 5px;
        }

        /* Logo */
        .brand-link {
            display: flex;
            align-items: center;
            justify-content: center;
            margin-bottom: 20px;
        }

        .brand-link img {
            max-height: 50px;
            margin-right: 10px;
        }

        /* Content wrapper */
        .content-wrapper {
            margin-left: 15%;
            padding: 20px;
            background-color: #f8fafc;
            min-height: 100vh;
        }

        /* Table */
        table.table {
            border-radius: 10px;
            overflow: hidden;
            background-color: #fff;
        }

        table.table th,
        table.table td {
            vertical-align: middle !important;
        }

        .table img {
            max-width: 50px;
            border-radius: 5px;
        }
    </style>
</head>

<body>
    <div class="wrapper">

        <!-- Sidebar -->
        <aside class="main-sidebar sidebar-dark-primary elevation-4">
            <a href="/" style="color:white;text-decoration:none"
                class="brand-link d-flex align-items-center justify-content-center">
                <!-- Use Font Awesome icon instead of image -->
                <i class="fa-solid fa-hospital-symbol fa-2x" style="color:white; margin-right:10px;"></i>
                <span class="brand-text font-weight-bold">PMS</span>
            </a>

            <div class="sidebar">
                <!-- Sidebar Menu -->
                <nav class="mt-3">
                    <ul class="nav nav-pills nav-sidebar flex-column">
                        <li class="nav-item">
                            <a href="/" class="nav-link d-flex align-center">
                                <i class="fa-solid fa-home"></i>
                                <p class="m-0">Dashboard</p>
                            </a>
                        </li>
                        <li class="nav-item">
                            <a href="/patients" class="nav-link d-flex align-center">
                                <i class="fa-solid fa-user-injured"></i>
                                <p class="m-0">Patients</p>
                            </a>
                        </li>

                    </ul>
                </nav>
            </div>
        </aside>

        <!-- Content Wrapper -->
<div class="content-wrapper">