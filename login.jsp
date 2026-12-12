<%@ page contentType="text/html; charset=UTF-8" %>
<%@ include file="conexion.jsp" %>
<%
    String msg = "";
    String usuarioPrevio = "";
    Integer intentos = (Integer) session.getAttribute("intentosLogin");
    if (intentos == null) intentos = 0;

    if ("POST".equalsIgnoreCase(request.getMethod())) {
        String u = request.getParameter("usuario");
        String p = request.getParameter("password");
        if (u != null) usuarioPrevio = u.trim();

        if (intentos >= 3) {
            msg = "Cuenta bloqueada temporalmente por superar 3 intentos fallidos. Cierre y abra el navegador para reintentar.";
        } else if (con != null) {
            PreparedStatement ps = null;
            ResultSet rs = null;
            try {
                ps = con.prepareStatement(
                    "SELECT usuario, rol FROM usuarios WHERE usuario=? AND password=? AND rol='admin'"
                );
                ps.setString(1, usuarioPrevio);
                ps.setString(2, p);
                rs = ps.executeQuery();
                if (rs.next()) {
                    session.removeAttribute("intentosLogin");
                    session.setAttribute("admin", rs.getString("usuario"));
                    response.sendRedirect("principal.jsp");
                    return;
                } else {
                    intentos++;
                    session.setAttribute("intentosLogin", intentos);
                    if (intentos >= 3) {
                        msg = "Cuenta bloqueada temporalmente por superar 3 intentos fallidos.";
                    } else {
                        msg = "Usuario o contraseña incorrectos. Intento " + intentos + " de 3.";
                    }
                }
            } catch (Exception e) {
                msg = "No fue posible validar las credenciales en este momento.";
            } finally {
                try { if (rs != null) rs.close(); } catch (Exception ignored) {}
                try { if (ps != null) ps.close(); } catch (Exception ignored) {}
            }
        }
    }
%>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8">
  <title>Login Administrador</title>
  <link rel="stylesheet" href="css/bootstrap.min.css">
  <link rel="stylesheet" href="css/style.css?v=7">
</head>
<body>
  <div class="login-wrapper">
    <div class="login-box">
      <div class="login-header">
        <h3>Iniciar Sesión (Administrador)</h3>
      </div>
      <div class="login-body">
        <% if (!msg.isEmpty()) { %>
          <div class="alert alert-danger"><%= msg %></div>
        <% } %>
        <form method="post">
          <div class="form-group">
            <label for="usuario">Usuario <span class="text-danger">*</span></label>
            <input type="text" id="usuario" name="usuario" class="form-control" value="<%= usuarioPrevio %>" title="Ingrese su usuario administrador" required>
          </div>
          <div class="form-group">
            <label for="password">Contraseña <span class="text-danger">*</span></label>
            <input type="password" id="password" name="password" class="form-control" title="Ingrese su contraseña" required>
          </div>
          <button type="submit" class="btn btn-primary btn-block">Entrar</button>
        </form>
        <div class="text-center login-footer-link">
          <a href="index.jsp">Volver al inicio</a>
        </div>
      </div>
    </div>
  </div>
</body>
</html>