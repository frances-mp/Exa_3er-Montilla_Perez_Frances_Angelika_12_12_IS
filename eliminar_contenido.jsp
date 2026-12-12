<%@ page contentType="text/html; charset=UTF-8" %>
<%@ include file="conexion.jsp" %>
<%
    if (session.getAttribute("admin") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    String idStr = request.getParameter("id");
    if (con != null && idStr != null && !idStr.trim().isEmpty()) {
        PreparedStatement ps = null;
        try {
            ps = con.prepareStatement("DELETE FROM contenidos WHERE id = ?");
            ps.setInt(1, Integer.parseInt(idStr.trim()));
            ps.executeUpdate();
        } finally {
            try { if (ps != null) ps.close(); } catch (Exception ignored) {}
        }
    }
    response.sendRedirect("admin_contenido.jsp?msg=eliminado");
%>