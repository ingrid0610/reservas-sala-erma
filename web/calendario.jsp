<%-- 
    Document   : calendario
    Created on : 22 oct. 2025, 1:33:18 a. m.
    Author     : Usuario
--%>

<%@page import="java.sql.*, Persistencia.Conexion"%>
<%@page contentType="text/html;charset=UTF-8"%>
<%
if (session.getAttribute("usuario_id") == null) {
    response.sendRedirect("index.jsp");
    return;
}
%>
<html>
<head>
    <title>Calendario de Reservas</title>
    <link href="js/index.global.min.css" rel="stylesheet">
    <script src="js/index.global.min.js"></script>
    <style>
        body { font-family: Arial; background:#f0f2f7; margin:0; }
        header { background:#1c2961; color:white; text-align:center; padding:15px; font-size:20px; }
        h1 {text-align: center; color: blue; font-size:18px;}
        #calendar { max-width:90%; margin:20px auto; background:white; padding:10px; border-radius:10px; }
        table { width:90%; margin:20px auto; border-collapse:collapse; background:white; }
        th, td { border:1px solid #ccc; padding:5px; text-align:center; }
        th { background:#1c2961; color:white; }
        button { background:#c0392b; color:white; border:none; padding:5px 8px; border-radius:5px; cursor:pointer; }
        button:hover { background:#e74c3c; }
    </style>
</head>
<body>

<header>Calendario de Reservas - Espacio ERMA</header>
<p style="text-align:center;">
    Bienvenido/a, <b><%=session.getAttribute("nombre")%></b> |
    <a href="nuevaReserva.jsp">Nueva reserva</a> |
    <a href="cerrarSesion.jsp">Cerrar sesión</a>
</p>

<%
StringBuilder eventos = new StringBuilder("[");
try {
Connection conn = Conexion.getConnection();

String consulta = 
    "SELECT r.id, r.usuario_id, u.nombre AS usuario, e.nombre AS espacio, " +
    "r.fecha, r.fechaInicio, r.fechaFin " +
    "FROM reserva r " +
    "JOIN espacio e ON r.espacio_id = e.id " +
    "JOIN usuario u ON r.usuario_id = u.id " +
    "WHERE r.estado='pendiente' " +
    "ORDER BY r.fecha, r.fechaInicio";

Statement st = conn.createStatement();
ResultSet rs = st.executeQuery(consulta);

//usuario logueado
Integer idUsuario = (Integer) session.getAttribute("usuario_id");

%>

<!-- Tabla de reservas activas -->
<table>
<tr>
<th>ID</th>
<th>Usuario</th>
<th>Espacio</th>
<th>Fecha</th>
<th>Inicio</th>
<th>Fin</th>
<th>Acción</th>
</tr>

<%
while(rs.next()){
    int id = rs.getInt("id");
    int usuarioReserva = rs.getInt("usuario_id");
    String usuarioNombre = rs.getString("usuario");
    String espacio = rs.getString("espacio");
    String fecha = rs.getString("fecha");
    String inicio = rs.getString("fechaInicio");
    String fin = rs.getString("fechaFin");

    // Eventos
    eventos.append("{title:'")
           .append(usuarioNombre.replace("\\\\", "\\\\\\\\").replace("'", "\\\\'").replace("\\n", " "))
           .append(" - ")
           .append(espacio.replace("\\\\", "\\\\\\\\").replace("'", "\\\\'").replace("\\n", " "))
           .append("', start:'").append(fecha).append("T").append(inicio)
           .append("', end:'").append(fecha).append("T").append(fin).append("'},");
%>

<tr>
<td><%=id%></td>
<td><%=usuarioNombre%></td>
<td><%=espacio%></td>
<td><%=fecha%></td>
<td><%=inicio%></td>
<td><%=fin%></td>

<td>
<%
    // Permitir cancelar solo si el usuario logueado la hizo
    if(idUsuario != null && usuarioReserva == idUsuario.intValue()){
%>
<form method="post" action="cancelarReserva.jsp" style="margin:0;">
<input type="hidden" name="id" value="<%=id%>">
<button type="submit">Cancelar</button>
</form>
<%
    } else {
        out.print("-");
    }
%>
</td>

</tr>

<%
} // fin while
%>

</table>

<%
rs.close();
st.close();
conn.close();
} catch (Exception e) {
    application.log("Error al cargar el calendario de reservas de ERMA.", e);
    out.println("<p style='text-align:center;color:#c0392b;'>No se pudo cargar el calendario en este momento. Inténtalo nuevamente más tarde.</p>");
}
if (eventos.length() > 1 && eventos.charAt(eventos.length()-1) == ',') eventos.setLength(eventos.length()-1);
eventos.append("]");
%>

<!-- Calendario -->
<div id="calendar"></div>

<script>
document.addEventListener('DOMContentLoaded', function() {

    var calendarEl = document.getElementById('calendar');
    var eventos = <%=eventos.toString()%>;

    var calendar = new FullCalendar.Calendar(calendarEl, {
        initialView:'timeGridWeek',
        locale:'es',
        slotMinTime:'08:00:00',
        slotMaxTime:'21:00:00',
        allDaySlot:false,
        contentHeight:'auto',

        headerToolbar:{
            left:'prev,next today',
            center:'title',
            right:'timeGridDay,timeGridWeek,dayGridMonth'
        },

        events:eventos,

        dateClick:function(info){

            var fecha = info.dateStr.substring(0,10);
            var hora = "";

            if (calendar.view.type === "dayGridMonth") {
                hora = prompt("Ingrese la hora (HH:MM):", "08:00");
                if (!hora) return;
            } else {
                if (info.dateStr.length > 10) {
                    hora = info.dateStr.substring(11,16);
                } else {
                    hora = "08:00";
                }
            }

            if(confirm("¿Reservar el "+fecha+" a las "+hora+"?")){
                window.location = "nuevaReserva.jsp?fecha="+fecha+"&inicio="+hora;
            }
        }

    });

    calendar.render();
});
</script>

</body>
</html>
