/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Persistencia;

/**
 *
 * @author Usuario
 */
import Logica.Material;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class MaterialDAO {

    public void insertarMaterial(Material m) {
        String sql = "INSERT INTO material (nombre, cantidad_total) VALUES (?, ?)";
        try (Connection conn = Conexion.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, m.getNombre());
            ps.setInt(2, m.getCantidad_total());
            ps.executeUpdate();
        } catch (SQLException e) {
            System.out.println("Error al insertar material: " + e.getMessage());
        }
    }

    public List<Material> listarMateriales() {
        List<Material> lista = new ArrayList<>();
        String sql = "SELECT * FROM material";
        try (Connection conn = Conexion.getConnection();
             Statement st = conn.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) {
                Material m = new Material();
                m.setId(rs.getInt("id"));
                m.setNombre(rs.getString("nombre"));
                m.setCantidad_total(rs.getInt("cantidad_total"));
                lista.add(m);
            }
        } catch (SQLException e) {
            System.out.println("Error al listar materiales: " + e.getMessage());
        }
        return lista;
    }

    public void eliminarMaterial(int id) {
        String sql = "DELETE FROM material WHERE id = ?";
        try (Connection conn = Conexion.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            ps.executeUpdate();
        } catch (SQLException e) {
            System.out.println("Error al eliminar material: " + e.getMessage());
        }
    }

    public void actualizarCantidad(int id, int nuevaCantidad) {
        String sql = "UPDATE material SET cantidad_total = ? WHERE id = ?";
        try (Connection conn = Conexion.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, nuevaCantidad);
            ps.setInt(2, id);
            ps.executeUpdate();
        } catch (SQLException e) {
            System.out.println("Error al actualizar cantidad: " + e.getMessage());
        }
    }
}
