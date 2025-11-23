<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="model.Cliente"%>
<!DOCTYPE html>
<html>
<head>
    <title>Formulario Cliente</title>
    <meta charset="UTF-8">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">
</head>
<body class="bg-light">

<%
    Cliente c = (Cliente) request.getAttribute("cliente");
    boolean esEditar = (c != null);
%>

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
    <div class="row justify-content-center">
        <div class="col-lg-8 col-xl-7">
            <div class="card shadow-sm border-0 rounded-4">
                <div class="card-header bg-primary text-white rounded-top-4">
                    <h5 class="mb-0">
                        <i class="bi bi-person-badge me-1"></i>
                        <%= esEditar ? "Editar Cliente" : "Nuevo Cliente" %>
                    </h5>
                </div>

                <div class="card-body">
                    <form action="ClienteServlet" method="post" class="row g-3">
                        <input type="hidden" name="id_cliente"
                               value="<%= esEditar ? c.getId_cliente() : "" %>">

                        <div class="col-md-4">
                            <label class="form-label">NIT</label>
                            <input type="text" name="nit" class="form-control"
                                   value="<%= esEditar ? c.getNit() : "" %>" required>
                        </div>

                        <div class="col-md-4">
                            <label class="form-label">Nombres</label>
                            <input type="text" name="nombres" class="form-control"
                                   value="<%= esEditar ? c.getNombres() : "" %>" required>
                        </div>

                        <div class="col-md-4">
                            <label class="form-label">Apellidos</label>
                            <input type="text" name="apellidos" class="form-control"
                                   value="<%= esEditar ? c.getApellidos() : "" %>" required>
                        </div>

                        <div class="col-md-4">
                            <label class="form-label">Género</label>
                            <select name="genero" class="form-select">
                                <option value="M" <%= (esEditar && c.isGenero()) ? "selected" : "" %>>Masculino</option>
                                <option value="F" <%= (esEditar && !c.isGenero()) ? "selected" : "" %>>Femenino</option>
                            </select>
                        </div>

                        <div class="col-md-4">
                            <label class="form-label">Teléfono</label>
                            <input type="text" name="telefono" class="form-control"
                                   value="<%= esEditar ? c.getTelefono() : "" %>">
                        </div>

                        <div class="col-md-4">
                            <label class="form-label">Correo electrónico</label>
                            <input type="email" name="correo_electronico" class="form-control"
                                   value="<%= esEditar ? c.getCorreo_electronico() : "" %>">
                        </div>

                        <div class="col-md-4">
                            <label class="form-label">Fecha de nacimiento</label>
                            <input type="date" name="fecha_nacimiento" class="form-control"
                                   value="<%= (esEditar && c.getFecha_nacimiento() != null)
                                            ? c.getFecha_nacimiento().toString() : "" %>">
                        </div>

                        <div class="col-12 d-flex justify-content-end mt-3">
                            <a href="ClienteServlet?accion=listar" class="btn btn-outline-secondary me-2">
                                <i class="bi bi-x-circle"></i> Cancelar
                            </a>
                            <button type="submit" class="btn btn-primary">
                                <i class="bi bi-save"></i>
                                <%= esEditar ? "Actualizar" : "Guardar" %>
                            </button>
                        </div>
                    </form>
                </div>

            </div>
        </div>
    </div>
</div>

</body>
</html>
