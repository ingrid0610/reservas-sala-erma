/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Logica;

/**
 *
 * @author Usuario
 */
public class ReservaMaterial {
    private int cantidad;
    private int material_id;
    private int reserva_id;
    
    public ReservaMaterial (){}

    public ReservaMaterial(int cantidad, int material_id, int reserva_id) {
        this.cantidad = cantidad;
        this.material_id = material_id;
        this.reserva_id = reserva_id;
    }

    public int getCantidad() {
        return cantidad;
    }

    public void setCantidad(int cantidad) {
        this.cantidad = cantidad;
    }

    public int getMaterial_id() {
        return material_id;
    }

    public void setMaterial_id(int material_id) {
        this.material_id = material_id;
    }

    public int getReserva_id() {
        return reserva_id;
    }

    public void setReserva_id(int reserva_id) {
        this.reserva_id = reserva_id;
    }

    @Override
    public String toString() {
        return "ReservaMaterial{" + "cantidad=" + cantidad + ", material_id=" + material_id + ", reserva_id=" + reserva_id + '}';
    }
    
    
}
