/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Logica;

/**
 *
 * @author Usuario
 */

import java.sql.Timestamp;

public class Usuario {

    private int id;
    private String nombre;
    private String tipo;
    private String area;
    private Timestamp creadoEn;

    public Usuario() {}

    public Usuario(int id, String nombre, String tipo, String area, Timestamp creadoEn) {
        this.id = id;
        this.nombre = nombre;
        this.tipo = tipo;
        this.area = area;
        this.creadoEn = creadoEn;
    }

    public int getId() {
        return id;
    }
    public void setId(int id) {
        this.id = id;
    }

    public String getNombre() {
        return nombre;
    }
    public void setNombre(String nombre) {
        this.nombre = nombre;
    }

    public String getTipo() {
        return tipo;
    }
    public void setTipo(String tipo) {
        this.tipo = tipo;
    }

    public String getArea() {
        return area;
    }
    public void setArea(String area) {
        this.area = area;
    }

    public Timestamp getCreadoEn() {
        return creadoEn;
    }
    public void setCreadoEn(Timestamp creadoEn) {
        this.creadoEn = creadoEn;
    }

    @Override
    public String toString() {
        return "Usuario{" + 
               "id=" + id + 
               ", nombre='" + nombre + '\'' +
               ", tipo='" + tipo + '\'' +
               ", area='" + area + '\'' +
               ", creadoEn=" + creadoEn + 
               '}';
    }
}

