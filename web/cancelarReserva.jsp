<%-- 
    Document   : cancelarReserva
    Created on : 29 oct. 2025, 20:47:26
    Author     : Usuario
--%>
<%@page import="java.sql.*, Persistencia.Conexion"%>
<%@page contentType="text/html;charset=UTF-8"%>
<html>
<head>
<title>Cancelar Reserva</title>
</head>
<body>
<%
    String idStr = request.getParameter("id");
    Integer usuarioLogueado = (Integer) session.getAttribute("usuario_id");

    if(idStr != null && usuarioLogueado != null){
        Connection conn = null;
        PreparedStatement psCheck = null;
        PreparedStatement psCancel = null;
        ResultSet rsCheck = null;

        try {
            int reservaId = Integer.parseInt(idStr);
            conn = Conexion.getConnection();

            psCheck = conn.prepareStatement(
                "SELECT usuario_id FROM reserva WHERE id=? AND estado='pendiente'"
            );
            psCheck.setInt(1, reservaId);
            rsCheck = psCheck.executeQuery();

            if(rsCheck.next()){
                int propietario = rsCheck.getInt("usuario_id");
                if(propietario == usuarioLogueado){
                    psCancel = conn.prepareStatement(
                        "UPDATE reserva SET estado='cancelada' WHERE id=?"
                    );
                    psCancel.setInt(1, reservaId);
                    psCancel.executeUpdate();
                } 
                // Si no es dueño, no hace nada
            }

        } catch(Exception e){
            application.log("Error al cancelar una reserva en ERMA.", e);
        } finally {
            try { if(rsCheck != null) rsCheck.close(); } catch(SQLException e) { application.log("Error al cerrar consulta de reserva.", e); }
            try { if(psCheck != null) psCheck.close(); } catch(SQLException e) { application.log("Error al cerrar consulta de reserva.", e); }
            try { if(psCancel != null) psCancel.close(); } catch(SQLException e) { application.log("Error al cerrar actualización de reserva.", e); }
            try { if(conn != null) conn.close(); } catch(SQLException e) { application.log("Error al cerrar conexión de base de datos.", e); }
        }

        response.sendRedirect("calendario.jsp?resultado=cancelacion");

    } else { //si no hay id o no está logueado redirige
        response.sendRedirect("calendario.jsp?resultado=cancelacion");
    }
%>
</body>
</html>
