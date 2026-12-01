/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Logica;

/**
 *
 * @author Usuario
 */
public class Docente {
    private int id_usuario;
    private String asignatura;
    
    public Docente (){}

    public Docente(int id_usuario, String asignatura) {
        this.id_usuario = id_usuario;
        this.asignatura = asignatura;
    }

    public int getId_usuario() {
        return id_usuario;
    }

    public void setId_usuario(int id_usuario) {
        this.id_usuario = id_usuario;
    }

    public String getAsignatura() {
        return asignatura;
    }

    public void setAsignatura(String asignatura) {
        this.asignatura = asignatura;
    }

    @Override
    public String toString() {
        return "Docente{" + "id_usuario=" + id_usuario + ", asignatura=" + asignatura + '}';
    }

  
}
