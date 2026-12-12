<%@ page contentType="text/html; charset=UTF-8" %>
<%@ include file="conexion.jsp" %>
<%
    if (session.getAttribute("admin") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    String msg = request.getParameter("msg");
%>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8">
  <title>Gestionar Contenidos</title>
  <link rel="stylesheet" href="css/bootstrap.min.css">
  <link rel="stylesheet" href="css/style.css?v=7">
</head>
<body>
  <div class="container admin-main">
    <div class="admin-card">
      <div class="admin-header">
        <h2>Nuevo Contenido (Excel / IA Generativa)</h2>
        <p>Registra tips prácticos, consejos rápidos o videos breves para el catálogo.</p>
      </div>
      <div class="admin-body">
        <% if ("guardado".equals(msg)) { %>
          <div class="alert alert-success">Contenido guardado correctamente en la base de datos.</div>
        <% } else if ("eliminado".equals(msg)) { %>
          <div class="alert alert-warning">Contenido eliminado correctamente.</div>
        <% } %>

        <form action="guardar_contenido.jsp" method="post">
          <div class="form-group">
            <label>1. Título del curso o tip <span class="text-danger">*</span></label>
            <input type="text" name="titulo" maxlength="120" class="form-control" title="Escriba el título del tip o curso" required>
          </div>
          <div class="form-group">
            <label>2. Tipo (Tip, Consejo o Video breve) <span class="text-danger">*</span></label>
            <select name="tipo_tip" class="form-control" title="Seleccione el tipo de contenido" required>
              <option value="Tip práctico">Tip práctico</option>
              <option value="Consejo rápido">Consejo rápido</option>
              <option value="Video breve">Video breve</option>
            </select>
          </div>
          <div class="form-group">
            <label>3. Descripción / Consejo rápido (o enlace de YouTube / ruta videos/...mp4) <span class="text-danger">*</span></label>
            <textarea id="descripcion" name="descripcion" maxlength="500" class="form-control" rows="3" title="Máximo 500 caracteres" oninput="verificarLimite(this)" required></textarea>
            <small id="alertaLimite" class="text-danger" style="display:none;">Este campo está limitado a 500 caracteres.</small>
          </div>
          <div class="form-group">
            <label>Nombre de imagen en carpeta img/ (opcional)</label>
            <input type="text" name="imagen" maxlength="120" class="form-control" placeholder="Ej. excel_formulas.jpeg" title="Opcional: nombre del archivo dentro de la carpeta img/">
          </div>
          <div class="botones-form">
            <button type="submit" class="btn btn-success">Guardar Contenido</button>
            <a href="catalogo.jsp" class="btn btn-info">Ver Catálogo</a>
            <a href="principal.jsp" class="btn btn-default">Panel</a>
            <a href="index.jsp" class="btn btn-default">Inicio</a>
            <a href="logout.jsp" class="btn btn-danger">Cerrar Sesión</a>
          </div>
        </form>
      </div>
    </div>

    <div class="tabla-panel">
      <h4>Lista de Contenidos Registrados</h4>
      <div class="table-responsive">
        <table class="table table-bordered table-striped">
          <thead>
            <tr>
              <th>ID</th>
              <th>Título</th>
              <th>Tipo</th>
              <th>Descripción</th>
              <th>Imagen</th>
              <th>Acción</th>
            </tr>
          </thead>
          <tbody>
<%
    if (con != null) {
        Statement st = con.createStatement();
        ResultSet rs = st.executeQuery("SELECT * FROM contenidos ORDER BY id DESC");
        while (rs.next()) {
            int idCont = rs.getInt("id");
%>
            <tr>
              <td><%= idCont %></td>
              <td><%= rs.getString("titulo") %></td>
              <td><%= rs.getString("tipo_tip") %></td>
              <td><%= rs.getString("descripcion") %></td>
              <td><%= rs.getString("imagen") %></td>
              <td>
                <a href="eliminar_contenido.jsp?id=<%= idCont %>" class="btn btn-danger btn-xs" onclick="return confirm('¿Está seguro de que desea eliminar este contenido?');">Eliminar</a>
              </td>
            </tr>
<%
        }
        rs.close();
        st.close();
    }
%>
          </tbody>
        </table>
      </div>
    </div>
  </div>

  <script>
    function verificarLimite(campo) {
      var aviso = document.getElementById("alertaLimite");
      if (campo.value.length >= 500) {
        aviso.style.display = "block";
        alert("Este campo está limitado a 500 caracteres");
      } else {
        aviso.style.display = "none";
      }
    }
  </script>
</body>
</html>