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
        List matriculas = new ArrayList();
        matriculas.add(new Object[]{"M001", "A001", "P2025-1", "2025-03-15", "activo"});
        matriculas.add(new Object[]{"M002", "A002", "P2025-1", "2025-03-15", "activo"});
        matriculas.add(new Object[]{"M003", "A003", "P2025-1", "2025-03-15", "retirado"});
        
        List periodos = new ArrayList();
        periodos.add(new Object[]{"P2025-1", "2025-I", "2025-03-01", "2025-07-31", "activo"});
        periodos.add(new Object[]{"P2024-2", "2024-II", "2024-08-01", "2024-12-31", "finalizado"});
%>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Gestión de Matrículas - <%=nombre %></title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
</head>
<body>
    <jsp:include page="master.jsp" />
    <div class="container" style="margin-top: 100px;">
        <div class="row">
            <div class="col-md-12">
                <h1>Gestión de Matrículas</h1>
                <p class="lead">Administra las matrículas de los estudiantes</p>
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
                            <div class="col-md-4">
                                <label for="periodo" class="form-label">Período Académico</label>
                                <select class="form-select" id="periodo">
                                    <option value="">Todos los períodos</option>
                                    <% for (int i = 0; i < periodos.size(); i++) { %>
                                    <% Object[] periodo = (Object[])periodos.get(i); %>
                                    <option value="<%=periodo[0] %>"><%=periodo[1] %></option>
                                    <% } %>
                                </select>
                            </div>
                            <div class="col-md-4">
                                <label for="estado" class="form-label">Estado</label>
                                <select class="form-select" id="estado">
                                    <option value="">Todos los estados</option>
                                    <option value="activo">Activo</option>
                                    <option value="retirado">Retirado</option>
                                    <option value="finalizado">Finalizado</option>
                                </select>
                            </div>
                            <div class="col-md-4">
                                <label for="buscar" class="form-label">Buscar</label>
                                <input type="text" class="form-control" id="buscar" placeholder="Código de matrícula o alumno">
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        
        <!-- Acciones -->
        <div class="row mb-3">
            <div class="col-md-12">
                <a href="matriculaInsertar.jsp" class="btn btn-success">
                    <i class="fas fa-plus"></i> Nueva Matrícula
                </a>
                <button class="btn btn-primary" onclick="exportarReporte()">
                    <i class="fas fa-download"></i> Exportar Reporte
                </button>
            </div>
        </div>
        
        <!-- Tabla de matrículas -->
        <div class="row">
            <div class="col-md-12">
                <div class="card">
                    <div class="card-header">
                        <h5 class="card-title mb-0">Lista de Matrículas</h5>
                    </div>
                    <div class="card-body">
                        <div class="table-responsive">
                            <table class="table table-striped table-hover">
                                <thead class="table-dark">
                                    <tr>
                                        <th>Código</th>
                                        <th>Alumno</th>
                                        <th>Período</th>
                                        <th>Fecha Matrícula</th>
                                        <th>Estado</th>
                                        <th>Acciones</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <% for (int i = 0; i < matriculas.size(); i++) { %>
                                    <% Object[] matricula = (Object[])matriculas.get(i); %>
                                    <tr>
                                        <td><%=matricula[0] %></td>
                                        <td>Alumno <%=matricula[1] %></td>
                                        <td>
                                            <% for (int j = 0; j < periodos.size(); j++) { %>
                                                <% Object[] periodo = (Object[])periodos.get(j); %>
                                                <% if (periodo[0].equals(matricula[2])) { %>
                                                    <%=periodo[1] %>
                                                <% } %>
                                            <% } %>
                                        </td>
                                        <td><%=matricula[3] %></td>
                                        <td>
                                            <span class="badge bg-<%=matricula[4].equals("activo") ? "success" : matricula[4].equals("retirado") ? "warning" : "secondary" %>">
                                                <%=matricula[4].toString().toUpperCase() %>
                                            </span>
                                        </td>
                                        <td>
                                            <a class="btn btn-warning btn-sm" href="matriculaActualizar.jsp?id=<%=matricula[0] %>">
                                                <i class="fas fa-edit"></i> Editar
                                            </a>
                                            <a class="btn btn-info btn-sm" href="matriculaDetalle.jsp?id=<%=matricula[0] %>">
                                                <i class="fas fa-eye"></i> Ver Detalle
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
    </script>
    <% } %>
</body>
</html>
