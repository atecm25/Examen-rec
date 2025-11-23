<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Sistema de Clientes</title>
    <meta charset="UTF-8">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">

    <style>
        body {
            min-height: 100vh;
            background: radial-gradient(circle at top, #0d6efd 0, #031525 55%, #000 100%);
            display: flex;
            flex-direction: column;
        }
        .main-card {
            max-width: 600px;
        }
    </style>
</head>
<body class="text-light">

<!-- Barra superior -->
<nav class="navbar navbar-expand-lg navbar-dark bg-dark shadow-sm">
    <div class="container">
        <span class="navbar-brand fw-bold">
            Sistema de Clientes
        </span>
        <span class="ms-auto text-light fw-semibold">
            Universidad Mariano Gálvez - BDM
        </span>
    </div>
</nav>

<!-- Contenido principal -->
<div class="container d-flex justify-content-center align-items-center flex-grow-1">
    <div class="card main-card shadow-lg border-0 rounded-4">
        <div class="card-body text-center p-5">
            <h2 class="fw-bold mb-3 text-primary">Gestión de Clientes</h2>
            <p class="text-muted mb-4">
                Administra la información de tus clientes de forma rápida y organizada:
                crea, consulta, actualiza y elimina registros.
            </p>
            <a href="ClienteServlet?accion=listar" class="btn btn-primary btn-lg px-4">
                <i class="bi bi-people-fill me-1"></i> Clientes
            </a>
        </div>
    </div>
</div>

</body>
</html>
