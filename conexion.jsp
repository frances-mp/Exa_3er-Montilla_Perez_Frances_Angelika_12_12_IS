<%@ page import="java.sql.*" %>
<%
    String url = "jdbc:mysql://localhost:3306/plataforma_excel_ia?useSSL=false&serverTimezone=UTC";
    String user = "root";
    String pass = "";
    Connection con = null;
    try {
        Class.forName("com.mysql.jdbc.Driver");
        con = DriverManager.getConnection(url, user, pass);
    } catch (Exception e) {
        out.println("<p style='color:red;'>Error de conexión: " + e.getMessage() + "</p>");
    }
%>