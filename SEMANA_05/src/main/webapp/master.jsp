<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Title</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
</head>
<body>
    <nav class="navbar bg-primary navbar-expand-lg fixed-top">
        <div class="container">
            <a class="navbar-brand link-warning fs-3" href="principal.jsp">Stack</a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarScroll" aria-controls="navbarScroll" aria-expanded="false" aria-label="Toggle navigation">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarScroll">
                <ul class="navbar-nav mx-auto my-2 my-lg-0 navbar-nav-scroll" style="--bs-scroll-height: 100px;">
                    <li class="nav-item">
                        <a class="nav-link link-light" href="principal.jsp">Inicio</a>
                    </li>
                            <li class="nav-item dropdown">
                                <a class="nav-link link-light dropdown-toggle" href="#" role="button" data-bs-toggle="dropdown" aria-expanded="false">
                                    Gestión Académica
                                </a>
                                <ul class="dropdown-menu">
                                    <li><a class="dropdown-item" href="cursoMan.jsp">Cursos</a></li>
                                    <li><a class="dropdown-item" href="cursoInsertar.jsp">Nuevo Curso</a></li>
                                    <li><hr class="dropdown-divider"></li>
                                    <li><a class="dropdown-item" href="matriculaMan.jsp">Matrículas</a></li>
                                    <li><a class="dropdown-item" href="notasMan.jsp">Notas</a></li>
                                    <li><a class="dropdown-item" href="asistenciaMan.jsp">Asistencia</a></li>
                                </ul>
                            </li>
                            <li class="nav-item dropdown">
                                <a class="nav-link link-light dropdown-toggle" href="#" role="button" data-bs-toggle="dropdown" aria-expanded="false">
                                    Reportes
                                </a>
                                <ul class="dropdown-menu">
                                    <li><a class="dropdown-item" href="reportes.jsp">Estadísticas</a></li>
                                    <li><a class="dropdown-item" href="reportes.jsp#notas">Reporte de Notas</a></li>
                                    <li><a class="dropdown-item" href="reportes.jsp#asistencia">Reporte de Asistencia</a></li>
                                </ul>
                            </li>
                </ul>
                <form class="d-flex" role="search">
                    <input class="form-control me-2" type="search" placeholder="Buscar" aria-label="Search">
                    <button class="btn btn-outline-light" type="submit">Búsqueda</button>
                </form>
            </div>
        </div>
    </nav>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>