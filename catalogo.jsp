<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.util.regex.*" %>
<%@ include file="conexion.jsp" %>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8">
  <title>Catálogo de Cursos y Tips</title>
  <link rel="stylesheet" href="css/bootstrap.min.css">
  <link rel="stylesheet" href="css/style.css?v=7">
</head>
<body>
  <div class="container catalogo-main">
    <div class="catalogo-header clearfix">
      <h2 class="pull-left">Catálogo: Excel + IA Generativa</h2>
      <div class="pull-right catalogo-header-btns">
        <a href="admin_contenido.jsp" class="btn btn-success btn-sm">Gestionar Contenidos</a>
        <a href="index.jsp" class="btn btn-default btn-sm">Inicio</a>
      </div>
    </div>

    <div class="row">
<%
    if (con != null) {
        Statement st = con.createStatement();
        ResultSet rs = st.executeQuery("SELECT * FROM contenidos ORDER BY id ASC LIMIT 3");
        Pattern ytPattern = Pattern.compile("(?:v=|youtu\\.be/|embed/)([a-zA-Z0-9_-]{11})");
        Pattern mp4Pattern = Pattern.compile("(videos/[a-zA-Z0-9._-]+\\.mp4)", Pattern.CASE_INSENSITIVE);
        while (rs.next()) {
            String titulo = rs.getString("titulo");
            String tipo = rs.getString("tipo_tip");
            String desc = rs.getString("descripcion");
            String img = rs.getString("imagen");
            if (img == null || img.trim().isEmpty()) img = "default.jpeg";

            String videoId = null;
            String videoLocal = null;
            if (desc != null) {
                Matcher mYt = ytPattern.matcher(desc);
                if (mYt.find()) {
                    videoId = mYt.group(1);
                }
                Matcher mMp4 = mp4Pattern.matcher(desc);
                if (mMp4.find()) {
                    videoLocal = mMp4.group(1);
                }
            }
            String descLimpia = desc != null ? desc.replaceAll("(?i)videos/[a-zA-Z0-9._-]+\\.mp4", "").trim() : "";
%>
      <div class="col-md-4 col-sm-4 col-xs-12">
        <div class="catalogo-card">
          <div class="catalogo-media">
<% if (videoLocal != null) { %>
            <video controls preload="metadata">
              <source src="<%= videoLocal %>" type="video/mp4">
              Tu navegador no soporta la reproducción de video.
            </video>
<% } else if (videoId != null) { %>
            <iframe src="https://www.youtube.com/embed/<%= videoId %>" title="<%= titulo %>" allowfullscreen></iframe>
<% } else { %>
            <img src="img/<%= img %>" alt="<%= titulo %>">
<% } %>
          </div>
          <div class="card-body">
            <span class="label label-default"><%= tipo %></span>
            <h4 class="card-title"><%= titulo %></h4>
            <p class="card-text"><%= descLimpia %></p>
          </div>
        </div>
      </div>
<%
        }
        rs.close();
        st.close();
    }
%>
    </div>
  </div>
</body>
</html>