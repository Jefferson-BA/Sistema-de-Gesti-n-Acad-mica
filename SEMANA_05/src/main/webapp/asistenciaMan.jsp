<%@ page import="com.tecsup.semana_05.model.entities.Administrador" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.ArrayList" %>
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
        
        // Datos de ejemplo - usando objetos simples
        List asistencias = new ArrayList();
        asistencias.add(new Object[]{"A001", "S001", "DM001", "asistió", "2025-03-15", ""});
        asistencias.add(new Object[]{"A002", "S001", "DM002", "tardanza", "2025-03-15", "Llegó 10 minutos tarde"});
        asistencias.add(new Object[]{"A003", "S002", "DM001", "falta", "2025-03-17", ""});
        
        List sesiones = new ArrayList();
        sesiones.add(new Object[]{"S001", "C001", "P2025-1", "2025-03-15", "Introducción a las Matemáticas", "Primera clase del curso"});
        sesiones.add(new Object[]{"S002", "C001", "P2025-1", "2025-03-17", "Álgebra Básica", "Segunda clase del curso"});
%>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Gestión de Asistencia - <%=nombre %></title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
</head>
<body>
    <jsp:include page="master.jsp" />
    <div class="container" style="margin-top: 100px;">
        <div class="row">
            <div class="col-md-12">
                <h1>Gestión de Asistencia</h1>
                <p class="lead">Administra la asistencia de los estudiantes</p>
            </div>
        </div>
        
        <!-- Filtros -->
        <div class="row mb-4">
            <div class="col-md-12">
                <div class="card">
                    <div class="card-header">
                        <h5 class="card-title mb-0">Filtros</h5>
                    </div>
                    <div class="card-body">
                        <div class="row">
                            <div class="col-md-3">
                                <label for="curso" class="form-label">Curso</label>
                                <select class="form-select" id="curso">
                                    <option value="">Todos los cursos</option>
                                    <option value="C001">Matemáticas</option>
                                    <option value="C002">Física</option>
                                    <option value="C003">Química</option>
                                </select>
                            </div>
                            <div class="col-md-3">
                                <label for="sesion" class="form-label">Sesión</label>
                                <select class="form-select" id="sesion">
                                    <option value="">Todas las sesiones</option>
                                    <% for (int i = 0; i < sesiones.size(); i++) { %>
                                    <% Object[] sesion = (Object[])sesiones.get(i); %>
                                    <option value="<%=sesion[0] %>"><%=sesion[4] %></option>
                                    <% } %>
                                </select>
                            </div>
                            <div class="col-md-3">
                                <label for="estado" class="form-label">Estado</label>
                                <select class="form-select" id="estado">
                                    <option value="">Todos los estados</option>
                                    <option value="asistió">Asistió</option>
                                    <option value="tardanza">Tardanza</option>
                                    <option value="falta">Falta</option>
                                    <option value="justificada">Justificada</option>
                                </select>
                            </div>
                            <div class="col-md-3">
                                <label for="fecha" class="form-label">Fecha</label>
                                <input type="date" class="form-control" id="fecha">
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        
        <!-- Acciones -->
        <div class="row mb-3">
            <div class="col-md-12">
                <a href="asistenciaRegistrar.jsp" class="btn btn-success">
                    <i class="fas fa-plus"></i> Registrar Asistencia
                </a>
                <button class="btn btn-primary" onclick="exportarReporte()">
                    <i class="fas fa-download"></i> Exportar Reporte
                </button>
                <button class="btn btn-warning" onclick="generarEstadisticas()">
                    <i class="fas fa-chart-bar"></i> Generar Estadísticas
                </button>
            </div>
        </div>
        
        <!-- Tabla de asistencia -->
        <div class="row">
            <div class="col-md-12">
                <div class="card">
                    <div class="card-header">
                        <h5 class="card-title mb-0">Lista de Asistencias</h5>
                    </div>
                    <div class="card-body">
                        <div class="table-responsive">
                            <table class="table table-striped table-hover">
                                <thead class="table-dark">
                                    <tr>
                                        <th>Código</th>
                                        <th>Alumno</th>
                                        <th>Sesión</th>
                                        <th>Fecha</th>
                                        <th>Estado</th>
                                        <th>Observaciones</th>
                                        <th>Acciones</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <% for (int i = 0; i < asistencias.size(); i++) { %>
                                    <% Object[] asistencia = (Object[])asistencias.get(i); %>
                                    <tr>
                                        <td><%=asistencia[0] %></td>
                                        <td>Alumno <%=asistencia[2] %></td>
                                        <td>
                                            <% for (int j = 0; j < sesiones.size(); j++) { %>
                                                <% Object[] sesion = (Object[])sesiones.get(j); %>
                                                <% if (sesion[0].equals(asistencia[1])) { %>
                                                    <%=sesion[4] %>
                                                <% } %>
                                            <% } %>
                                        </td>
                                        <td><%=asistencia[4] %></td>
                                        <td>
                                            <span class="badge bg-<%=asistencia[3].equals("asistió") ? "success" : asistencia[3].equals("tardanza") ? "warning" : asistencia[3].equals("falta") ? "danger" : "info" %>">
                                                <%=asistencia[3].toString().toUpperCase() %>
                                            </span>
                                        </td>
                                        <td><%=asistencia[5] %></td>
                                        <td>
                                            <a class="btn btn-warning btn-sm" href="asistenciaActualizar.jsp?id=<%=asistencia[0] %>">
                                                <i class="fas fa-edit"></i> Editar
                                            </a>
                                            <a class="btn btn-info btn-sm" href="asistenciaDetalle.jsp?id=<%=asistencia[0] %>">
                                                <i class="fas fa-eye"></i> Ver
                                            </a>
                                        </td>
                                    </tr>
                                    <% } %>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        function exportarReporte() {
            alert('Función de exportación en desarrollo');
        }
        
        function generarEstadisticas() {
            alert('Función de estadísticas en desarrollo');
        }
    </script>
    <% } %>
</body>
</html>
