package Persistencia;

import Logica.Reserva;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class ReservaDAO {

    public boolean insertarReserva(Reserva r) throws Exception {
        String validarSql = "SELECT COUNT(*) FROM reserva " +
                "WHERE fecha = ? AND espacio_id = ? AND estado = 'pendiente' " +
                "AND fechaInicio < ? AND fechaFin > ?";

        String insertarSql = "INSERT INTO reserva " +
                "(usuario_id, espacio_id, fecha, fechaInicio, fechaFin, recurrente, estado) " +
                "VALUES (?, ?, ?, ?, ?, ?, ?)";

        try (Connection conn = Conexion.getConnection()) {
            if (conn == null) {
                throw new SQLException("No se pudo conectar con la base de datos.");
            }

            conn.setAutoCommit(false);

            try {
                try (PreparedStatement ps = conn.prepareStatement(validarSql)) {
                    ps.setDate(1, r.getFecha());
                    ps.setInt(2, r.getEspacioId());
                    ps.setTime(3, r.getFechaFin());
                    ps.setTime(4, r.getFechaInicio());

                    try (ResultSet rs = ps.executeQuery()) {
                        if (rs.next() && rs.getInt(1) > 0) {
                            conn.rollback();
                            return false;
                        }
                    }
                }

                try (PreparedStatement ps = conn.prepareStatement(insertarSql)) {
                    ps.setInt(1, r.getUsuarioId());
                    ps.setInt(2, r.getEspacioId());
                    ps.setDate(3, r.getFecha());
                    ps.setTime(4, r.getFechaInicio());
                    ps.setTime(5, r.getFechaFin());
                    ps.setBoolean(6, r.isRecurrente());
                    ps.setString(7, r.getEstado());
                    ps.executeUpdate();
                }

                conn.commit();
                return true;

            } catch (Exception e) {
                conn.rollback();
                throw e;
            } finally {
                conn.setAutoCommit(true);
            }
        }
    }
}
