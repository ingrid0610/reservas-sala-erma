/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Logica;

/**
 *
 * @author Usuario
 */
public class Estudiante {
private int id_usuario;
private String grupo;
public Estudiante (){}
    public Estudiante(int id_usuario, String grupo) {
        this.id_usuario = id_usuario;
        this.grupo = grupo;
    }

    public int getId_usuario() {
        return id_usuario;
    }

    public void setId_usuario(int id_usuario) {
        this.id_usuario = id_usuario;
    }

    public String getGrupo() {
        return grupo;
    }

    public void setGrupo(String grupo) {
        this.grupo = grupo;
    }

    @Override
    public String toString() {
        return "Estudiante{" + "id_usuario=" + id_usuario + ", grupo=" + grupo + '}';
    }

}
