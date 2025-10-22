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
        List notas = new ArrayList();
        notas.add(new Object[]{"N001", "DM001", "E001", 18.5, "2025-03-15", "Excelente trabajo"});
        notas.add(new Object[]{"N002", "DM001", "E002", 16.0, "2025-03-15", "Buen desempeño"});
        notas.add(new Object[]{"N003", "DM002", "E001", 14.5, "2025-03-15", "Aprobado"});
        
        List evaluaciones = new ArrayList();
        evaluaciones.add(new Object[]{"E001", "C001", "Examen Parcial", 40.0, "Evaluación teórica"});
        evaluaciones.add(new Object[]{"E002", "C001", "Práctica", 30.0, "Trabajo práctico"});
        evaluaciones.add(new Object[]{"E003", "C001", "Proyecto Final", 30.0, "Proyecto integrador"});
%>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Gestión de Notas - <%=nombre %></title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
</head>
<body>
    <jsp:include page="master.jsp" />
    <div class="container" style="margin-top: 100px;">
        <div class="row">
            <div class="col-md-12">
                <h1>Gestión de Notas</h1>
                <p class="lead">Administra las calificaciones de los estudiantes</p>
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
                                <label for="evaluacion" class="form-label">Evaluación</label>
                                <select class="form-select" id="evaluacion">
                                    <option value="">Todas las evaluaciones</option>
                                    <% for (int i = 0; i < evaluaciones.size(); i++) { %>
                                    <% Object[] evaluacion = (Object[])evaluaciones.get(i); %>
                                    <option value="<%=evaluacion[0] %>"><%=evaluacion[2] %></option>
                                    <% } %>
                                </select>
                            </div>
                            <div class="col-md-3">
                                <label for="rango" class="form-label">Rango de Notas</label>
                                <select class="form-select" id="rango">
                                    <option value="">Todos los rangos</option>
                                    <option value="0-10">0 - 10</option>
                                    <option value="11-15">11 - 15</option>
                                    <option value="16-20">16 - 20</option>
                                </select>
                            </div>
                            <div class="col-md-3">
                                <label for="buscar" class="form-label">Buscar</label>
                                <input type="text" class="form-control" id="buscar" placeholder="Código de nota o alumno">
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        
        <!-- Acciones -->
        <div class="row mb-3">
            <div class="col-md-12">
                <a href="notaInsertar.jsp" class="btn btn-success">
                    <i class="fas fa-plus"></i> Nueva Nota
                </a>
                <button class="btn btn-primary" onclick="exportarReporte()">
                    <i class="fas fa-download"></i> Exportar Reporte
                </button>
                <button class="btn btn-warning" onclick="calcularPromedios()">
                    <i class="fas fa-calculator"></i> Calcular Promedios
                </button>
            </div>
        </div>
        
        <!-- Tabla de notas -->
        <div class="row">
            <div class="col-md-12">
                <div class="card">
                    <div class="card-header">
                        <h5 class="card-title mb-0">Lista de Notas</h5>
                    </div>
                    <div class="card-body">
                        <div class="table-responsive">
                            <table class="table table-striped table-hover">
                                <thead class="table-dark">
                                    <tr>
                                        <th>Código</th>
                                        <th>Alumno</th>
                                        <th>Evaluación</th>
                                        <th>Nota</th>
                                        <th>Fecha</th>
                                        <th>Observaciones</th>
                                        <th>Acciones</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <% for (int i = 0; i < notas.size(); i++) { %>
                                    <% Object[] nota = (Object[])notas.get(i); %>
                                    <tr>
                                        <td><%=nota[0] %></td>
                                        <td>Alumno <%=nota[1] %></td>
                                        <td>
                                            <% for (int j = 0; j < evaluaciones.size(); j++) { %>
                                                <% Object[] evaluacion = (Object[])evaluaciones.get(j); %>
                                                <% if (evaluacion[0].equals(nota[2])) { %>
                                                    <%=evaluacion[2] %>
                                                <% } %>
                                            <% } %>
                                        </td>
                                        <td>
                                            <span class="badge bg-<%=((Double)nota[3]) >= 16 ? "success" : ((Double)nota[3]) >= 11 ? "warning" : "danger" %>">
                                                <%=nota[3] %>
                                            </span>
                                        </td>
                                        <td><%=nota[4] %></td>
                                        <td><%=nota[5] %></td>
                                        <td>
                                            <a class="btn btn-warning btn-sm" href="notaActualizar.jsp?id=<%=nota[0] %>">
                                                <i class="fas fa-edit"></i> Editar
                                            </a>
                                            <a class="btn btn-danger btn-sm" href="notaEliminar.jsp?id=<%=nota[0] %>">
                                                <i class="fas fa-trash"></i> Eliminar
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
        
        function calcularPromedios() {
            alert('Función de cálculo de promedios en desarrollo');
        }
    </script>
    <% } %>
</body>
</html>
