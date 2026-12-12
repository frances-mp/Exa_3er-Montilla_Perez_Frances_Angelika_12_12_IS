<%@ page contentType="text/html; charset=UTF-8" %>
<%@ include file="conexion.jsp" %>
<%
    request.setCharacterEncoding("UTF-8");
    if (session.getAttribute("admin") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    String titulo = request.getParameter("titulo");
    String tipoTip = request.getParameter("tipo_tip");
    String descripcion = request.getParameter("descripcion");
    String imagen = request.getParameter("imagen");
    if (imagen == null || imagen.trim().isEmpty()) {
        imagen = "default.jpeg";
    }

    if (con != null && titulo != null && !titulo.trim().isEmpty()) {
        PreparedStatement ps = null;
        try {
            ps = con.prepareStatement(
                "INSERT INTO contenidos (titulo, tipo_tip, descripcion, imagen) VALUES (?, ?, ?, ?)"
            );
            ps.setString(1, titulo.trim());
            ps.setString(2, tipoTip != null ? tipoTip.trim() : "");
            ps.setString(3, descripcion != null ? descripcion.trim() : "");
            ps.setString(4, imagen.trim());
            ps.executeUpdate();
        } finally {
            try { if (ps != null) ps.close(); } catch (Exception ignored) {}
        }
    }
    response.sendRedirect("admin_contenido.jsp?msg=guardado");
%>