<%-- 
    Document   : Registro
    Created on : 28 oct. 2025, 16:11:26
    Author     : Equipo
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*, Persistencia.Conexion"%>
<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<title>Registro de Usuario - Espacio ERMA</title>
<style>
body { display: flex; justify-content: center; align-items: center; height: 100vh; background: linear-gradient(135deg, #2a3b8f, #4c68d7); font-family: Arial, sans-serif; }
.registro-container { background: white; padding: 30px 40px; border-radius: 12px; box-shadow: 0 4px 10px rgba(0,0,0,0.3); width: 400px; text-align: center; }
.registro-container h2 { color: #2a3b8f; margin-bottom: 20px; }
input, select { width: 100%; padding: 10px; margin: 8px 0; border-radius: 6px; border: 1px solid #ccc; font-size: 15px; }
button { width: 100%; padding: 10px; background: #2a3b8f; color: white; border: none; border-radius: 6px; font-weight: bold; cursor: pointer; }
button:hover { background: #1c2961; }
.mensaje { margin-top: 10px; font-weight: bold; }
a { display: block; margin-top: 10px; color: #2a3b8f; }
</style>
<script>
function mostrarCampos() {
    var tipo = document.getElementById("tipoUsuario").value;
    document.getElementById("campoGrupo").style.display = (tipo === "Estudiante") ? "block" : "none";
    document.getElementById("campoArea").style.display = (tipo === "Docente") ? "block" : "none";
    document.getElementById("campoAsignatura").style.display = (tipo === "Docente") ? "block" : "none";
}
</script>
</head>
<body>
<div class="registro-container">
<h2>Registro de Usuario</h2>
<form method="post">
    <label>Nombre:</label>
    <input type="text" name="nombre" required>

    <label>Tipo de usuario:</label>
    <select name="tipo" id="tipoUsuario" onchange="mostrarCampos()" required>
        <option value="">Seleccione...</option>
        <option value="Docente">Docente</option>
        <option value="Estudiante">Estudiante</option>
    </select>

    <div id="campoGrupo" style="display:none;">
        <label>Grupo:</label>
        <input type="text" name="grupo">
    </div>

    <div id="campoArea" style="display:none;">
        <label>Área:</label>
        <input type="text" name="area">
    </div>

    <div id="campoAsignatura" style="display:none;">
        <label>Asignatura que enseña:</label>
        <input type="text" name="asignatura">
    </div>

    <button type="submit">Registrar</button>
</form>

<a href="index.jsp">Volver al inicio de sesión</a>

<%
String nombre = request.getParameter("nombre");
String tipo = request.getParameter("tipo");
String grupo = request.getParameter("grupo");
String area = request.getParameter("area");
String asignatura = request.getParameter("asignatura");

if(nombre != null && tipo != null && !tipo.isEmpty()){
    try{
        Connection conn = Conexion.getConnection();
        if(conn != null){
            PreparedStatement psUser = conn.prepareStatement(
                "INSERT INTO usuario (nombre, tipo, area, creado_en) VALUES (?, ?, ?, NOW())",
                Statement.RETURN_GENERATED_KEYS
            );
            psUser.setString(1, nombre);
            psUser.setString(2, tipo);
            psUser.setString(3, tipo.equals("Docente") ? area : null);

            psUser.executeUpdate();
            ResultSet rsKeys = psUser.getGeneratedKeys();
            int idUsuario = 0;
            if(rsKeys.next()) idUsuario = rsKeys.getInt(1);
            psUser.close();

            if(tipo.equals("Docente") && asignatura != null && !asignatura.isEmpty()){
                PreparedStatement psDoc = conn.prepareStatement(
                    "INSERT INTO docente (id_usuario, asignatura) VALUES (?, ?)"
                );
                psDoc.setInt(1, idUsuario);
                psDoc.setString(2, asignatura);
                psDoc.executeUpdate();
                psDoc.close();
            } else if(tipo.equals("Estudiante") && grupo != null && !grupo.isEmpty()){
                PreparedStatement psEst = conn.prepareStatement(
                    "INSERT INTO estudiante (id_usuario, grupo) VALUES (?, ?)"
                );
                psEst.setInt(1, idUsuario);
                psEst.setString(2, grupo);
                psEst.executeUpdate();
                psEst.close();
            }
            conn.close();
            out.println("<p class='mensaje' style='color:green;'>Usuario registrado correctamente.</p>");
        }
    } catch(SQLException e){
        application.log("Error al registrar un usuario en ERMA.", e);
        out.println("<p class='mensaje' style='color:red;'>No se pudo completar el registro. Verifica los datos e inténtalo nuevamente.</p>");
    }
}
%>
</div>
</body>
</html>
