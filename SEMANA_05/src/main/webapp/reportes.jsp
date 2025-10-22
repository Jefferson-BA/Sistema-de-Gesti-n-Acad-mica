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
    <title>Reportes y Estadísticas - <%=nombre %></title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
</head>
<body>
    <jsp:include page="master.jsp" />
    <div class="container" style="margin-top: 100px;">
        <div class="row">
            <div class="col-md-12">
                <h1>Reportes y Estadísticas</h1>
                <p class="lead">Análisis del rendimiento académico</p>
            </div>
        </div>
        
        <!-- Estadísticas generales -->
        <div class="row mb-4">
            <div class="col-md-3">
                <div class="card bg-primary text-white">
                    <div class="card-body">
                        <div class="d-flex justify-content-between">
                            <div>
                                <h4 class="card-title">Total Cursos</h4>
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
                                <h4 class="card-title">Matrículas Activas</h4>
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
                                <h4 class="card-title">Promedio General</h4>
                                <h2 class="mb-0">16.5</h2>
                            </div>
                            <div class="align-self-center">
                                <i class="fas fa-chart-line fa-2x"></i>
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
                                <h4 class="card-title">% Asistencia</h4>
                                <h2 class="mb-0">85%</h2>
                            </div>
                            <div class="align-self-center">
                                <i class="fas fa-calendar-check fa-2x"></i>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        
        <!-- Gráficos -->
        <div class="row mb-4">
            <div class="col-md-6">
                <div class="card">
                    <div class="card-header">
                        <h5 class="card-title mb-0">Distribución de Notas</h5>
                    </div>
                    <div class="card-body">
                        <canvas id="notasChart" width="400" height="200"></canvas>
                    </div>
                </div>
            </div>
            <div class="col-md-6">
                <div class="card">
                    <div class="card-header">
                        <h5 class="card-title mb-0">Asistencia por Curso</h5>
                    </div>
                    <div class="card-body">
                        <canvas id="asistenciaChart" width="400" height="200"></canvas>
                    </div>
                </div>
            </div>
        </div>
        
        <!-- Reportes detallados -->
        <div class="row">
            <div class="col-md-12">
                <div class="card">
                    <div class="card-header">
                        <h5 class="card-title mb-0">Reportes Detallados</h5>
                    </div>
                    <div class="card-body">
                        <div class="row">
                            <div class="col-md-4 mb-3">
                                <div class="card border-primary">
                                    <div class="card-body text-center">
                                        <i class="fas fa-chart-bar fa-3x text-primary mb-3"></i>
                                        <h5 class="card-title">Reporte de Notas</h5>
                                        <p class="card-text">Análisis detallado del rendimiento académico</p>
                                        <a href="#" class="btn btn-primary" onclick="generarReporteNotas()">Generar</a>
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-4 mb-3">
                                <div class="card border-success">
                                    <div class="card-body text-center">
                                        <i class="fas fa-calendar-check fa-3x text-success mb-3"></i>
                                        <h5 class="card-title">Reporte de Asistencia</h5>
                                        <p class="card-text">Estadísticas de participación estudiantil</p>
                                        <a href="#" class="btn btn-success" onclick="generarReporteAsistencia()">Generar</a>
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-4 mb-3">
                                <div class="card border-warning">
                                    <div class="card-body text-center">
                                        <i class="fas fa-user-graduate fa-3x text-warning mb-3"></i>
                                        <h5 class="card-title">Reporte de Matrículas</h5>
                                        <p class="card-text">Información de inscripciones por período</p>
                                        <a href="#" class="btn btn-warning" onclick="generarReporteMatriculas()">Generar</a>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Gráfico de distribución de notas
        const notasCtx = document.getElementById('notasChart').getContext('2d');
        const notasChart = new Chart(notasCtx, {
            type: 'doughnut',
            data: {
                labels: ['0-10', '11-15', '16-20'],
                datasets: [{
                    data: [5, 15, 25],
                    backgroundColor: ['#dc3545', '#ffc107', '#28a745']
                }]
            },
            options: {
                responsive: true,
                plugins: {
                    legend: {
                        position: 'bottom'
                    }
                }
            }
        });
        
        // Gráfico de asistencia por curso
        const asistenciaCtx = document.getElementById('asistenciaChart').getContext('2d');
        const asistenciaChart = new Chart(asistenciaCtx, {
            type: 'bar',
            data: {
                labels: ['Matemáticas', 'Física', 'Química', 'Biología'],
                datasets: [{
                    label: 'Porcentaje de Asistencia',
                    data: [85, 90, 78, 92],
                    backgroundColor: ['#007bff', '#28a745', '#ffc107', '#dc3545']
                }]
            },
            options: {
                responsive: true,
                scales: {
                    y: {
                        beginAtZero: true,
                        max: 100
                    }
                }
            }
        });
        
        function generarReporteNotas() {
            alert('Generando reporte de notas...');
        }
        
        function generarReporteAsistencia() {
            alert('Generando reporte de asistencia...');
        }
        
        function generarReporteMatriculas() {
            alert('Generando reporte de matrículas...');
        }
    </script>
    <% } %>
</body>
</html>
