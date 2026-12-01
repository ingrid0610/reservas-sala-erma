<%-- 
    Document   : insertar
    Created on : 22 oct. 2025, 1:32:55 a. m.
    Author     : Usuario
--%>
<%@ page import="Logica.Reserva, Persistencia.ReservaDAO, java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <title>Registrar Reserva</title>
</head>
<body>
    <h1>Registrar nueva reserva</h1>

<%
    String inicio = request.getParameter("inicio");
    String fin = request.getParameter("fin");
    String usuarioStr = request.getParameter("usuario_id");
    String espacioStr = request.getParameter("espacio_id");
    String fechaStr = request.getParameter("fecha"); // Nuevo input de fecha

    if (inicio != null && fin != null && usuarioStr != null && espacioStr != null && fechaStr != null
        && !inicio.isEmpty() && !fin.isEmpty() && !usuarioStr.isEmpty() && !espacioStr.isEmpty() && !fechaStr.isEmpty()) {

        try {
            int usuarioId = Integer.parseInt(usuarioStr);
            int espacioId = Integer.parseInt(espacioStr);

            java.sql.Time fechaInicio = java.sql.Time.valueOf(inicio + ":00");
            java.sql.Time fechaFin = java.sql.Time.valueOf(fin + ":00");

            // Validar que la hora de fin sea mayor que la de inicio
            if(fechaFin.before(fechaInicio) || fechaFin.equals(fechaInicio)){
                out.println("<p style='color:red;'>La hora de fin debe ser mayor que la hora de inicio.</p>");
                return;
            }

            // Conexión para verificar solapamiento
            Connection conn = Persistencia.Conexion.getConnection();
            PreparedStatement psCheck = conn.prepareStatement(
                "SELECT COUNT(*) FROM reserva " +
                "WHERE estado='pendiente' " +
                "AND espacio_id=? " +
                "AND fecha=? " +
                "AND NOT (fechaFin <= ? OR fechaInicio >= ?)"
            );
            psCheck.setInt(1, espacioId);
            psCheck.setDate(2, java.sql.Date.valueOf(fechaStr));
            psCheck.setTime(3, fechaInicio);
            psCheck.setTime(4, fechaFin);

            ResultSet rsCheck = psCheck.executeQuery();
            boolean hayConflicto = false;
            if(rsCheck.next() && rsCheck.getInt(1) > 0){
                hayConflicto = true;
            }
            rsCheck.close();
            psCheck.close();
            conn.close();

            if(hayConflicto){
                out.println("<p style='color:red;'>Ya existe una reserva en ese horario. Elija otro horario disponible.</p>");
                return;
            }

            // Crear reserva si no hay conflicto
            Reserva r = new Reserva();
            r.setUsuarioId(usuarioId);
            r.setEspacioId(espacioId);
            r.setFechaInicio(fechaInicio);
            r.setFechaFin(fechaFin);
            r.setRecurrente(false);
            r.setEstado("pendiente");

            new ReservaDAO().insertarReserva(r);

            out.println("<p style='color:green;'>Reserva creada correctamente.</p>");

        } catch(Exception e){
            application.log("Error al crear una reserva desde insertar.jsp.", e);
            out.println("<p style='color:red;'>No se pudo completar la reserva. Inténtalo nuevamente.</p>");
        }

    } else if(request.getMethod().equalsIgnoreCase("POST")){
        out.println("<p style='color:red;'>Por favor completa todos los campos.</p>");
    }
%>

<form method="post">
    <p>Fecha: <input type="date" name="fecha" value="<%= fechaStr != null ? fechaStr : "" %>" required></p>
    <p>Hora de inicio: <input type="time" name="inicio" value="<%= inicio != null ? inicio : "" %>" required></p>
    <p>Hora de fin: <input type="time" name="fin" value="<%= fin != null ? fin : "" %>" required></p>
    Usuario ID: <input type="number" name="usuario_id" value="<%= usuarioStr != null ? usuarioStr : "" %>" required><br>
    Espacio ID: <input type="number" name="espacio_id" value="<%= espacioStr != null ? espacioStr : "" %>" required><br>
    <input type="submit" value="Confirmar reserva">
</form>

<a href="calendario.jsp">Volver al calendario</a>
</body>
</html>
