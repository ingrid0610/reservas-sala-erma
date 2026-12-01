/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Logica;

/**
 *
 * @author Usuario
 */
public class Material {
    private int cantidad_total;
    private int id;
    private String nombre;
public Material (){}
    public Material(int cantidad_total, int id, String nombre) {
        this.cantidad_total = cantidad_total;
        this.id = id;
        this.nombre = nombre;
    }

    public int getCantidad_total() {
        return cantidad_total;
    }

    public void setCantidad_total(int cantidad_total) {
        this.cantidad_total = cantidad_total;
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

    @Override
    public String toString() {
        return "Material{" + "cantidad_total=" + cantidad_total + ", id=" + id + ", nombre=" + nombre + '}';
    }
    
    
}
