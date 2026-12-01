<%@page import="java.sql.*, java.time.*, Persistencia.Conexion"%>
<%@page contentType="text/html;charset=UTF-8"%>
<%
    Integer usuarioLogueado = (Integer) session.getAttribute("usuario_id");

    if (usuarioLogueado == null) {
        response.sendRedirect("index.jsp");
        return;
    }

    String mensaje = "";
    String colorMensaje = "red";

    if ("POST".equalsIgnoreCase(request.getMethod())) {
        String espacioStr = request.getParameter("espacio");
        String materialStr = request.getParameter("material");
        String cantidadStr = request.getParameter("cantidad");
        String fechaStr = request.getParameter("fecha");
        String inicioStr = request.getParameter("inicio");
        String finStr = request.getParameter("fin");

        Connection conn = null;

        try {
            if (espacioStr == null || materialStr == null || cantidadStr == null ||
                fechaStr == null || inicioStr == null || finStr == null ||
                espacioStr.isEmpty() || materialStr.isEmpty() || cantidadStr.isEmpty() ||
                fechaStr.isEmpty() || inicioStr.isEmpty() || finStr.isEmpty()) {
                throw new IllegalArgumentException("Completa todos los campos.");
            }

            int espacioId = Integer.parseInt(espacioStr);
            int materialId = Integer.parseInt(materialStr);
            int cantidad = Integer.parseInt(cantidadStr);

            if (cantidad < 1) {
                throw new IllegalArgumentException("La cantidad debe ser mayor que cero.");
            }

            LocalDate fechaElegida = LocalDate.parse(fechaStr);
            LocalDate hoy = LocalDate.now(ZoneId.of("America/Montevideo"));

            if (fechaElegida.isBefore(hoy)) {
                throw new IllegalArgumentException("No se puede reservar en fechas pasadas.");
            }

            LocalTime horaInicio = LocalTime.parse(inicioStr);
            LocalTime horaFin = LocalTime.parse(finStr);

            if (!horaFin.isAfter(horaInicio)) {
                throw new IllegalArgumentException("La hora de fin debe ser posterior a la hora de inicio.");
            }

            LocalTime limiteInicio = LocalTime.of(8, 0);
            LocalTime limiteFin = LocalTime.of(22, 0);

            if (horaInicio.isBefore(limiteInicio) || horaFin.isAfter(limiteFin)) {
                throw new IllegalArgumentException("Solo se puede reservar entre las 08:00 y las 22:00.");
            }

            if (fechaElegida.equals(hoy)) {
                LocalTime horaActual = LocalTime.now(ZoneId.of("America/Montevideo"));
                if (!horaInicio.isAfter(horaActual)) {
                    throw new IllegalArgumentException("Para hoy, selecciona una hora posterior a la hora actual.");
                }
            }

            conn = Conexion.getConnection();
            if (conn == null) {
                throw new IllegalArgumentException("No se pudo conectar con la base de datos. Comprueba XAMPP y MySQL.");
            }

            conn.setAutoCommit(false);

            // Comprobar que el espacio no tenga otra reserva en ese horario.
            String consulta = "SELECT COUNT(*) FROM reserva " +
                              "WHERE espacio_id=? AND fecha=? AND estado='pendiente' " +
                              "AND fechaInicio < ? AND fechaFin > ?";

            PreparedStatement psCheck = conn.prepareStatement(consulta);
            psCheck.setInt(1, espacioId);
            psCheck.setDate(2, java.sql.Date.valueOf(fechaElegida));
            psCheck.setTime(3, java.sql.Time.valueOf(horaFin));
            psCheck.setTime(4, java.sql.Time.valueOf(horaInicio));

            ResultSet rsCheck = psCheck.executeQuery();
            boolean hayConflicto = rsCheck.next() && rsCheck.getInt(1) > 0;
            rsCheck.close();
            psCheck.close();

            if (hayConflicto) {
                conn.rollback();
                throw new IllegalArgumentException("Ese espacio ya está reservado en el horario seleccionado. Elige otro.");
            }

            String insertar = "INSERT INTO reserva " +
                "(usuario_id, espacio_id, fecha, fechaInicio, fechaFin, recurrente, estado) " +
                "VALUES (?, ?, ?, ?, ?, ?, ?)";

            PreparedStatement ps = conn.prepareStatement(insertar, Statement.RETURN_GENERATED_KEYS);
            ps.setInt(1, usuarioLogueado);
            ps.setInt(2, espacioId);
            ps.setDate(3, java.sql.Date.valueOf(fechaElegida));
            ps.setTime(4, java.sql.Time.valueOf(horaInicio));
            ps.setTime(5, java.sql.Time.valueOf(horaFin));
            ps.setBoolean(6, false);
            ps.setString(7, "pendiente");
            ps.executeUpdate();

            ResultSet claves = ps.getGeneratedKeys();
            int reservaId = 0;
            if (claves.next()) {
                reservaId = claves.getInt(1);
            }
            claves.close();
            ps.close();

            if (reservaId == 0) {
                conn.rollback();
                throw new IllegalArgumentException("No se pudo obtener el número de la reserva.");
            }

            // Guardar el material asociado a la reserva.
            PreparedStatement psMaterial = conn.prepareStatement(
                "INSERT INTO reserva_material (reserva_id, material_id, cantidad) VALUES (?, ?, ?)"
            );
            psMaterial.setInt(1, reservaId);
            psMaterial.setInt(2, materialId);
            psMaterial.setInt(3, cantidad);
            psMaterial.executeUpdate();
            psMaterial.close();

            conn.commit();
            response.sendRedirect("calendario.jsp?reserva=ok");
            return;

        } catch (IllegalArgumentException e) {
            if (e instanceof NumberFormatException) {
                mensaje = "Revisa los datos ingresados e inténtalo nuevamente.";
            } else {
                mensaje = e.getMessage();
            }
        } catch (Exception e) {
            application.log("Error inesperado al procesar una reserva en ERMA.", e);
            try {
                if (conn != null) conn.rollback();
            } catch (SQLException ex) {
                application.log("No se pudo revertir la operación de reserva.", ex);
            }
            mensaje = "No se pudo completar la reserva. Inténtalo nuevamente más tarde.";
        } finally {
            try {
                if (conn != null) {
                    conn.setAutoCommit(true);
                    conn.close();
                }
            } catch (SQLException e) {
                // Cierre de conexión.
            }
        }
    }
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Nueva Reserva</title>
    <style>
        body {
            font-family: Arial;
            background:#eef2f7;
            text-align:center;
            padding-top:50px;
        }
        form {
            background:white;
            display:inline-block;
            padding:20px;
            border-radius:10px;
        }
        input, select {
            width:100%;
            padding:5px;
            margin:5px 0;
        }
        button {
            background:#1c2961;
            color:white;
            padding:8px 12px;
            border:none;
            border-radius:5px;
            cursor:pointer;
        }
        button:hover {
            background:#2e3f91;
        }
        .mensaje {
            font-weight:bold;
            margin-top:10px;
        }
    </style>
</head>
<body>

    <h2>Crear Nueva Reserva</h2>

    <form method="post">
        <p><b>Usuario:</b> <%= session.getAttribute("nombre") %></p>

        <label>Espacio:</label>
        <select name="espacio" required>
            <%
                try (Connection connLista = Conexion.getConnection();
                     Statement stE = connLista.createStatement();
                     ResultSet rsE = stE.executeQuery("SELECT id, nombre FROM espacio ORDER BY nombre")) {
                    while (rsE.next()) {
            %>
                <option value="<%=rsE.getInt("id")%>"><%=rsE.getString("nombre")%></option>
            <%
                    }
                } catch (Exception e) {
                    application.log("Error al cargar los espacios disponibles.", e);
                    out.println("<option value=''>No se pudieron cargar los espacios</option>");
                }
            %>
        </select>

        <label>Material:</label>
        <select name="material" required>
            <%
                try (Connection connLista = Conexion.getConnection();
                     Statement stM = connLista.createStatement();
                     ResultSet rsM = stM.executeQuery("SELECT id, nombre FROM material ORDER BY nombre")) {
                    while (rsM.next()) {
            %>
                <option value="<%=rsM.getInt("id")%>"><%=rsM.getString("nombre")%></option>
            <%
                    }
                } catch (Exception e) {
                    application.log("Error al cargar los materiales disponibles.", e);
                    out.println("<option value=''>No se pudieron cargar los materiales</option>");
                }
            %>
        </select>

        <label>Cantidad:</label>
        <input type="number" name="cantidad" min="1" value="1" required>

        <label>Fecha:</label>
        <input type="date" name="fecha"
               value="<%=request.getParameter("fecha") != null ? request.getParameter("fecha") : ""%>"
               min="<%=LocalDate.now(ZoneId.of("America/Montevideo"))%>" required>

        <label>Hora de inicio:</label>
        <input type="time" name="inicio"
               value="<%=request.getParameter("inicio") != null ? request.getParameter("inicio") : ""%>"
               min="08:00" max="21:59" required>

        <label>Hora de fin:</label>
        <input type="time" name="fin" min="08:01" max="22:00" required>

        <button type="submit">Guardar Reserva</button>
    </form>

    <% if (!mensaje.isEmpty()) { %>
        <p class="mensaje" style="color:<%=colorMensaje%>;"><%=mensaje%></p>
    <% } %>

    <p><a href="calendario.jsp">Ir hacia atrás</a></p>

</body>
</html>
