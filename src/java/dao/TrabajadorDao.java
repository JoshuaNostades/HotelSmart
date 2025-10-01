/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Interface.java to edit this template
 */
package dao;

import entidad.Trabajador;
import java.util.List;

/**
 *
 * @author JOSHUA
 */
public interface TrabajadorDao {

    // Crear un nuevo trabajador
    boolean crearTrabajador(Trabajador trabajador);

    // Obtener un trabajador por su ID
    Trabajador obtenerTrabajadorPorId(int idTrabajador);

    // Obtener un trabajador por su correo (para login)
    Trabajador obtenerTrabajadorPorCorreo(String correo);

    // Obtener todos los trabajadores
    List<Trabajador> listarTrabajadores();

    // Actualizar datos de un trabajador
    boolean actualizarTrabajador(Trabajador trabajador);

    // Eliminar trabajador (puede ser físico o solo marcar como inactivo)
    boolean eliminarTrabajador(int idTrabajador);

    // Cambiar estado activo/inactivo
    boolean cambiarEstadoTrabajador(int idTrabajador, boolean activo);

    // Verificar login (correo + contraseña)
    boolean verificarLogin(String correo, String contraseña);

}
