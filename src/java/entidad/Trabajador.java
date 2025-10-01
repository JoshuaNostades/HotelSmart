/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package entidad;

import java.util.Date;

/**
 *
 * @author JOSHUA
 */
public class Trabajador {
    
    private int idTrabajador;
    private String dni;
    private String cel;
    private String nombre;
    private String seg_nombre;
    private String apellido;
    private String seg_apellido;
    private String correo;
    private String contraseña;
    private int idRol;
    private Date fechaCreacion;
    private boolean activo;

    public Trabajador() {
    }

    public Trabajador(int idTrabajador, String dni, String cel, String nombre, String seg_nombre, String apellido, String seg_apellido, String correo, String contraseña, int idRol, Date fechaCreacion, boolean activo) {
        this.idTrabajador = idTrabajador;
        this.dni = dni;
        this.cel = cel;
        this.nombre = nombre;
        this.seg_nombre = seg_nombre;
        this.apellido = apellido;
        this.seg_apellido = seg_apellido;
        this.correo = correo;
        this.contraseña = contraseña;
        this.idRol = idRol;
        this.fechaCreacion = fechaCreacion;
        this.activo = activo;
    }

    public int getIdTrabajador() {
        return idTrabajador;
    }

    public void setIdTrabajador(int idTrabajador) {
        this.idTrabajador = idTrabajador;
    }

    public String getDni() {
        return dni;
    }

    public void setDni(String dni) {
        this.dni = dni;
    }

    public String getCel() {
        return cel;
    }

    public void setCel(String cel) {
        this.cel = cel;
    }

    public String getNombre() {
        return nombre;
    }

    public void setNombre(String nombre) {
        this.nombre = nombre;
    }

    public String getSeg_nombre() {
        return seg_nombre;
    }

    public void setSeg_nombre(String seg_nombre) {
        this.seg_nombre = seg_nombre;
    }

    public String getApellido() {
        return apellido;
    }

    public void setApellido(String apellido) {
        this.apellido = apellido;
    }

    public String getSeg_apellido() {
        return seg_apellido;
    }

    public void setSeg_apellido(String seg_apellido) {
        this.seg_apellido = seg_apellido;
    }

    public String getCorreo() {
        return correo;
    }

    public void setCorreo(String correo) {
        this.correo = correo;
    }

    public String getContraseña() {
        return contraseña;
    }

    public void setContraseña(String contraseña) {
        this.contraseña = contraseña;
    }

    public int getIdRol() {
        return idRol;
    }

    public void setIdRol(int idRol) {
        this.idRol = idRol;
    }

    public Date getFechaCreacion() {
        return fechaCreacion;
    }

    public void setFechaCreacion(Date fechaCreacion) {
        this.fechaCreacion = fechaCreacion;
    }

    public boolean isActivo() {
        return activo;
    }

    public void setActivo(boolean activo) {
        this.activo = activo;
    }
    
    
    
    
}
