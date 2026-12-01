<%-- 
    Document   : index.jsp
    Created on : 23 oct. 2025, 15:55:10
    Author     : Equipo 06
--%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*, Persistencia.Conexion"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Inicio de sesión</title>
    <link rel="stylesheet" href="css/estilos.css">
</head>
<body>
    <div class="login-container">
        <h2>Acceso al Sistema de Reservas ERMA</h2>
        <form method="post">
            <label>Nombre de usuario:</label>
            <input type="text" name="nombre" required>

            <label>Tipo de usuario:</label>
            <select name="tipo">
                <option value="Docente">Docente</option>
                <option value="Estudiante">Estudiante</option>
            </select>

            <button type="submit">Ingresar</button>
        </form>

        <p><a href="Registro.jsp">Si no tiene cuenta, regístrese aquí</a></p>

        <%
        String nombre = request.getParameter("nombre");
        String tipo = request.getParameter("tipo");
        if (nombre != null && tipo != null) {
            try {
                Connection conn = Conexion.getConnection();
                if (conn == null) {
                    out.println("<p class='error'>No se pudo conectar con la base de datos. Verifica que XAMPP y MySQL estén encendidos.</p>");
                } else {
                PreparedStatement ps = conn.prepareStatement(
                    "SELECT id FROM usuario WHERE nombre = ? AND tipo = ?"
                );
                ps.setString(1, nombre);
                ps.setString(2, tipo);
                ResultSet rs = ps.executeQuery();
                if (rs.next()) {
                    //guarda el ID como número
                    session.setAttribute("usuario_id", rs.getInt("id"));
                    session.setAttribute("tipo_usuario", tipo);
                    session.setAttribute("nombre", nombre);
                    response.sendRedirect("calendario.jsp");
                } else {
                    out.println("<p class='error'>Usuario no encontrado. Verifica tus datos.</p>");
                }
                rs.close(); ps.close(); conn.close();
                }
            } catch (Exception e) {
                application.log("Error durante el inicio de sesión en ERMA.", e);
                out.println("<p class='error'>No se pudo completar el inicio de sesión. Inténtalo nuevamente más tarde.</p>");
            }
        }
        %>
    </div>
</body>
</html>

