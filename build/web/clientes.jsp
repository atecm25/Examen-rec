<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="model.Cliente"%>
<!DOCTYPE html>
<html>
<head>
    <title>Listado de Clientes</title>
    <meta charset="UTF-8">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">
</head>
<body class="bg-light">

<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-dark bg-dark shadow-sm mb-4">
    <div class="container">
        <a class="navbar-brand fw-bold" href="index.jsp">
            Sistema de Clientes
        </a>
        <span class="ms-auto text-light fw-semibold">
            Universidad Mariano Gálvez - BDM
        </span>
    </div>
</nav>

<div class="container mb-5">

    <div class="d-flex justify-content-between align-items-center mb-3">
        <div>
            <h3 class="fw-bold mb-0">Listado de Clientes</h3>
            <small class="text-muted">Registros almacenados en la base de datos</small>
        </div>
        <a href="ClienteServlet?accion=nuevo" class="btn btn-success">
            <i class="bi bi-plus-circle"></i> Nuevo Cliente
        </a>
    </div>

    <div class="card shadow-sm border-0 rounded-4">
        <div class="card-body p-0">
            <div class="table-responsive">
                <table class="table table-hover mb-0 align-middle">
                    <thead class="table-dark">
                    <tr>
                        <th>ID</th>
                        <th>NIT</th>
                        <th>Nombres</th>
                        <th>Apellidos</th>
                        <th>Género</th>
                        <th>Teléfono</th>
                        <th>Correo</th>
                        <th>Fecha Nac.</th>
                        <th class="text-center">Acciones</th>
                    </tr>
                    </thead>
                    <tbody>
                    <%
                        List<Cliente> lista = (List<Cliente>) request.getAttribute("listaClientes");
                        if (lista != null && !lista.isEmpty()) {
                            for (Cliente c : lista) {
                    %>
                    <tr>
                        <td><%= c.getId_cliente() %></td>
                        <td class="fw-semibold"><%= c.getNit() %></td>
                        <td><%= c.getNombres() %></td>
                        <td><%= c.getApellidos() %></td>
                        <td><%= c.isGenero() ? "Masculino" : "Femenino" %></td>
                        <td><%= c.getTelefono() %></td>
                        <td><%= c.getCorreo_electronico() %></td>
                        <td><%= c.getFecha_nacimiento() %></td>
                        <td class="text-center">
                            <a href="ClienteServlet?accion=editar&id=<%= c.getId_cliente() %>"
                               class="btn btn-sm btn-primary me-1">
                                <i class="bi bi-pencil-square"></i>
                            </a>
                            <a href="ClienteServlet?accion=eliminar&id=<%= c.getId_cliente() %>"
                               class="btn btn-sm btn-danger"
                               onclick="return confirm('¿Eliminar este cliente?');">
                                <i class="bi bi-trash3"></i>
                            </a>
                        </td>
                    </tr>
                    <%
                            }
                        } else {
                    %>
                    <tr>
                        <td colspan="9" class="text-center text-muted py-4">
                            No hay clientes registrados.
                        </td>
                    </tr>
                    <%
                        }
                    %>
                    </tbody>
                </table>
            </div>
        </div>
    </div>

    <a href="index.jsp" class="btn btn-secondary mt-3">
        <i class="bi bi-arrow-left"></i> Regresar
    </a>
</div>

</body>
</html>
