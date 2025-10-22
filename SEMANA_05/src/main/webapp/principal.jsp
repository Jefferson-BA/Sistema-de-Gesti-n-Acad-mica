<%@ page import="com.tecsup.semana_05.model.entities.Administrador" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<%
    HttpSession misesion = request.getSession();
    if(misesion.getAttribute("eladministrador")==null){
        response.sendRedirect("error.jsp");
    }else{
        Administrador adm = (Administrador)misesion.getAttribute("eladministrador");
        String nombre = adm.getNombres()+" "+adm.getApellidos();
%>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Intranet</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
</head>
<body>
    <jsp:include page="master.jsp" />
        <div class="container" style="margin-top: 100px;">
            <div class="row">
                <div class="col-md-12">
                    <h1>Bienvenido, <%=nombre %></h1>
                    <p class="lead">Sistema de Gestión Académica</p>
                </div>
            </div>
            
            <!-- Estadísticas principales -->
            <div class="row mb-4">
                <div class="col-md-3">
                    <div class="card bg-primary text-white">
                        <div class="card-body">
                            <div class="d-flex justify-content-between">
                                <div>
                                    <h4 class="card-title">Cursos</h4>
                                    <h2 class="mb-0">12</h2>
                                </div>
                                <div class="align-self-center">
                                    <i class="fas fa-book fa-2x"></i>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="card bg-success text-white">
                        <div class="card-body">
                            <div class="d-flex justify-content-between">
                                <div>
                                    <h4 class="card-title">Matrículas</h4>
                                    <h2 class="mb-0">45</h2>
                                </div>
                                <div class="align-self-center">
                                    <i class="fas fa-user-graduate fa-2x"></i>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="card bg-warning text-white">
                        <div class="card-body">
                            <div class="d-flex justify-content-between">
                                <div>
                                    <h4 class="card-title">Evaluaciones</h4>
                                    <h2 class="mb-0">28</h2>
                                </div>
                                <div class="align-self-center">
                                    <i class="fas fa-clipboard-check fa-2x"></i>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="card bg-info text-white">
                        <div class="card-body">
                            <div class="d-flex justify-content-between">
                                <div>
                                    <h4 class="card-title">Asistencias</h4>
                                    <h2 class="mb-0">156</h2>
                                </div>
                                <div class="align-self-center">
                                    <i class="fas fa-calendar-check fa-2x"></i>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Accesos rápidos -->
            <div class="row">
                <div class="col-md-6">
                    <div class="card">
                        <div class="card-header">
                            <h5 class="card-title mb-0">Gestión Académica</h5>
                        </div>
                        <div class="card-body">
                            <div class="row">
                                <div class="col-md-6 mb-3">
                                    <a href="cursoMan.jsp" class="btn btn-outline-primary w-100">
                                        <i class="fas fa-book me-2"></i>Gestionar Cursos
                                    </a>
                                </div>
                                <div class="col-md-6 mb-3">
                                    <a href="matriculaMan.jsp" class="btn btn-outline-success w-100">
                                        <i class="fas fa-user-graduate me-2"></i>Gestionar Matrículas
                                    </a>
                                </div>
                                <div class="col-md-6 mb-3">
                                    <a href="notasMan.jsp" class="btn btn-outline-warning w-100">
                                        <i class="fas fa-clipboard-check me-2"></i>Gestionar Notas
                                    </a>
                                </div>
                                <div class="col-md-6 mb-3">
                                    <a href="asistenciaMan.jsp" class="btn btn-outline-info w-100">
                                        <i class="fas fa-calendar-check me-2"></i>Gestionar Asistencia
                                    </a>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-md-6">
                    <div class="card">
                        <div class="card-header">
                            <h5 class="card-title mb-0">Reportes y Estadísticas</h5>
                        </div>
                        <div class="card-body">
                            <div class="row">
                                <div class="col-md-6 mb-3">
                                    <a href="reportes.jsp" class="btn btn-outline-secondary w-100">
                                        <i class="fas fa-chart-bar me-2"></i>Estadísticas Generales
                                    </a>
                                </div>
                                <div class="col-md-6 mb-3">
                                    <a href="reportes.jsp#notas" class="btn btn-outline-warning w-100">
                                        <i class="fas fa-chart-line me-2"></i>Reporte de Notas
                                    </a>
                                </div>
                                <div class="col-md-6 mb-3">
                                    <a href="reportes.jsp#asistencia" class="btn btn-outline-info w-100">
                                        <i class="fas fa-chart-pie me-2"></i>Reporte de Asistencia
                                    </a>
                                </div>
                                <div class="col-md-6 mb-3">
                                    <a href="reportes.jsp#matriculas" class="btn btn-outline-success w-100">
                                        <i class="fas fa-chart-area me-2"></i>Reporte de Matrículas
                                    </a>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
<% } %>
</html>
