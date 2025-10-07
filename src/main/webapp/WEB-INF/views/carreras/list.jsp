<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Gestión de Carreras</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Bootstrap Icons (corregido) -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">

    <style>
        body {
            background-color: #f4f6f8;
        }
        .navbar {
            background-color: #004080;
        }
        .navbar-brand, .navbar-nav .nav-link {
            color: #fff !important;
        }
        .table thead {
            background-color: #004080;
            color: #fff;
        }
        .table-hover tbody tr:hover {
            background-color: #e3f2fd;
        }
        .card {
            border-radius: 12px;
            box-shadow: 0 3px 10px rgba(0,0,0,0.1);
        }
        footer {
            text-align: center;
            padding: 15px;
            margin-top: 30px;
            background-color: #004080;
            color: white;
        }
    </style>
</head>
<body>

<!-- NAVBAR -->
<nav class="navbar navbar-expand-lg">
    <div class="container-fluid">
        <a class="navbar-brand" href="#">EduJSPApp</a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>
    </div>
</nav>

<!-- CONTENIDO -->
<div class="container mt-4">
    <div class="card p-4">
        <div class="d-flex justify-content-between align-items-center mb-3">
            <h3 class="text-primary mb-0">Listado de Carreras</h3>
            <a href="carreras?action=new" class="btn btn-success">
                <i class="bi bi-plus-circle"></i> Nueva Carrera
            </a>
        </div>

        <table class="table table-hover table-bordered align-middle">
            <thead>
            <tr>
                <th>ID</th>
                <th>Nombre</th>
                <th>Código</th>
                <th>Facultad</th>
                <th>Nivel</th>
                <th>Modalidades</th>
                <th>Estado</th>
                <th>Acciones</th>
            </tr>
            </thead>
            <tbody>
            <c:forEach var="c" items="${listaCarreras}">
                <tr>
                    <td>${c.id}</td>
                    <td>${c.nombre}</td>
                    <td>${c.codigo}</td>
                    <td>${c.facultad}</td>
                    <td>${c.nivel}</td>
                    <td>
                        <c:forEach var="m" items="${c.modalidades}">
                            <span class="badge bg-info text-dark me-1">${m}</span>
                        </c:forEach>
                    </td>
                    <td>
                        <c:choose>
                            <c:when test="${c.estadoActiva}">
                                <span class="badge bg-success">Activa</span>
                            </c:when>
                            <c:otherwise>
                                <span class="badge bg-secondary">Suspendida</span>
                            </c:otherwise>
                        </c:choose>
                    </td>
                    <td>
                        <a href="carreras?action=edit&id=${c.id}" class="btn btn-warning btn-sm">
                            <i class="bi bi-pencil-square"></i> Editar
                        </a>
                        <a href="carreras?action=delete&id=${c.id}" class="btn btn-danger btn-sm"
                           onclick="return confirm('¿Eliminar carrera?')">
                            <i class="bi bi-trash3"></i> Eliminar
                        </a>
                    </td>
                </tr>
            </c:forEach>
            </tbody>
        </table>
    </div>
</div>

<footer>
    <p>© 2025 Universidad San Pablo - Proyecto EduJSPApp</p>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
