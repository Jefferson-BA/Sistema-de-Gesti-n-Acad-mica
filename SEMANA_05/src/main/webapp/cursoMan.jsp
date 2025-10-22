<%@ page import="com.tecsup.semana_05.model.entities.Administrador" %>
<%@ page import="com.tecsup.semana_05.services.CursoService" %>
<%@ page import="com.tecsup.semana_05.services.Impl.CursoServiceImpl" %>
<%@ page import="com.tecsup.semana_05.model.entities.Curso" %>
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
        CursoService servicio = new CursoServiceImpl();
%>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Mantenimiento de Cursos! <%=nombre %></title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
</head>
<body>
            <jsp:include page="master.jsp" />
            <div class="container" style="margin-top: 100px;">
                <div class="row">
                    <div class="col-md-12">
                        <h1>Mantenimiento de Cursos!</h1>
                <div class="mb-3">
                    <a href="cursoInsertar.jsp" class="btn btn-success">
                        <i class="fas fa-plus"></i> Nuevo Curso
                    </a>
                </div>
                <div class="table-responsive">
                    <table class="table table-striped table-hover">
                        <thead class="table-dark">
                            <tr>
                                <th>CÓDIGO</th>
                                <th>NOMBRE</th>
                                <th>CRÉDITOS</th>
                                <th>ACCIONES</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% for (Curso curso : servicio.listar()) { %>
                            <tr>
                                <td><%=curso.getCodigo() %></td>
                                <td><%=curso.getNombre() %></td>
                                <td><%=curso.getCreditos() %></td>
                                <td>
                                    <a class="btn btn-warning btn-sm" href="cursoActualizar.jsp?id=<%=curso.getCodigo() %>">
                                        <i class="fas fa-edit"></i> Actualizar
                                    </a>
                                    <a class="btn btn-danger btn-sm" href="cursoEliminar.jsp?id=<%=curso.getCodigo() %>">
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
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <% } %>
</body>
</html>
