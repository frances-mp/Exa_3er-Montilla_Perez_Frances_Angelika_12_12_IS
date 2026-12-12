<%@ page contentType="text/html; charset=UTF-8" %>
<%
    if (session.getAttribute("admin") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8">
  <title>Panel Principal - Admin</title>
  <link rel="stylesheet" href="css/bootstrap.min.css">
  <link rel="stylesheet" href="css/style.css?v=7">
</head>
<body>
  <div class="container panel-main">
    <div class="row">
      <div class="col-md-8 col-md-offset-2">
        <div class="panel-card">
          <div class="panel-header">
            <h2>Panel de Administración — Excel e IA Generativa</h2>
            <p>Gestiona tips, consejos y videos breves para apoyar el aprendizaje en hojas de cálculo.</p>
          </div>
          <div class="panel-body">
            <div class="sesion-badge">
              Sesión activa: <strong><%= session.getAttribute("admin") %></strong>
            </div>
            <div class="acciones-admin">
              <a href="admin_contenido.jsp" class="btn btn-success">Registrar y Ver Contenidos</a>
              <a href="catalogo.jsp" class="btn btn-primary">Ver Catálogo</a>
              <a href="index.jsp" class="btn btn-default">Inicio</a>
              <a href="logout.jsp" class="btn btn-danger">Cerrar Sesión</a>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</body>
</html>