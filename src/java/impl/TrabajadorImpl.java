/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package impl;

import cnx.ConexionMySQL;
import dao.TrabajadorDao;
import entidad.Trabajador;
import java.util.List;
import java.sql.*;
import java.util.ArrayList;

/**
 *
 * @author JOSHUA
 */
public class TrabajadorImpl extends ConexionMySQL implements TrabajadorDao {

    @Override
    public boolean crearTrabajador(Trabajador trabajador) {

        String sql = "INSERT INTO Trabajadores (dni, cel, nombre, seg_nombre, apellido, seg_apellido, correo, contraseña, id_rol, activo) "
                + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, trabajador.getDni());
            ps.setString(2, trabajador.getCel());
            ps.setString(3, trabajador.getNombre());
            ps.setString(4, trabajador.getSeg_nombre());
            ps.setString(5, trabajador.getApellido());
            ps.setString(6, trabajador.getSeg_apellido());
            ps.setString(7, trabajador.getCorreo());
            ps.setString(8, trabajador.getContraseña());
            ps.setInt(9, trabajador.getIdRol());
            ps.setBoolean(10, trabajador.isActivo());

            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            System.out.println("Error en crearTrabajador: " + e.getMessage());
            return false;
        }
    }

    @Override
    public Trabajador obtenerTrabajadorPorId(int idTrabajador) {

        String sql = "SELECT * FROM Trabajadores WHERE id_trabajador = ?";
        Trabajador t = null;
        try (Connection conn = getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, idTrabajador);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                t = mapearTrabajador(rs);
            }
        } catch (Exception e) {
            System.out.println("Error en obtenerTrabajadorPorId: " + e.getMessage());
        }
        return t;

    }

    @Override
    public Trabajador obtenerTrabajadorPorCorreo(String correo) {

        String sql = "SELECT * FROM Trabajadores WHERE correo = ?";
        Trabajador t = null;
        try (Connection conn = getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, correo);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                t = mapearTrabajador(rs);
            }
        } catch (Exception e) {
            System.out.println("Error en obtenerTrabajadorPorCorreo: " + e.getMessage());
        }
        return t;

    }

    @Override
    public List<Trabajador> listarTrabajadores() {

        String sql = "SELECT * FROM Trabajadores";
        List<Trabajador> lista = new ArrayList<>();
        try (Connection conn = getConnection(); PreparedStatement ps = conn.prepareStatement(sql); ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                lista.add(mapearTrabajador(rs));
            }
        } catch (Exception e) {
            System.out.println("Error en listarTrabajadores: " + e.getMessage());
        }
        return lista;
    }

    @Override
    public boolean actualizarTrabajador(Trabajador trabajador) {

        String sql = "UPDATE Trabajadores SET dni=?, cel=?, nombre=?, seg_nombre=?, apellido=?, seg_apellido=?, correo=?, contraseña=?"
                + " WHERE id_trabajador=?";
        try (Connection conn = getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, trabajador.getDni());
            ps.setString(2, trabajador.getCel());
            ps.setString(3, trabajador.getNombre());
            ps.setString(4, trabajador.getSeg_nombre());
            ps.setString(5, trabajador.getApellido());
            ps.setString(6, trabajador.getSeg_apellido());
            ps.setString(7, trabajador.getCorreo());
            ps.setString(8, trabajador.getContraseña());
         
            ps.setInt(9, trabajador.getIdTrabajador());

            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            System.out.println("Error en actualizarTrabajador: " + e.getMessage());
            return false;
        }
    }
    
    public boolean actualizarRolEstado(Trabajador trabajador) {
    String sql = "UPDATE Trabajadores SET id_rol=?, activo=? WHERE id_trabajador=?";
    try (Connection conn = getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
        
        ps.setInt(1, trabajador.getIdRol());
        ps.setBoolean(2, trabajador.isActivo());
        ps.setInt(3, trabajador.getIdTrabajador());

        return ps.executeUpdate() > 0;
    } catch (Exception e) {
        System.out.println("Error en actualizarRolEstado: " + e.getMessage());
        return false;
    }
}


    @Override
    public boolean eliminarTrabajador(int idTrabajador) {

        String sql = "DELETE FROM Trabajadores WHERE id_trabajador=?";
        try (Connection conn = getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, idTrabajador);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            System.out.println("Error en eliminarTrabajador: " + e.getMessage());
            return false;
        }
    }

    @Override
    public boolean cambiarEstadoTrabajador(int idTrabajador, boolean activo) {

        String sql = "UPDATE Trabajadores SET activo=? WHERE id_trabajador=?";
        try (Connection conn = getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setBoolean(1, activo);
            ps.setInt(2, idTrabajador);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            System.out.println("Error en cambiarEstadoTrabajador: " + e.getMessage());
            return false;
        }
    }

    @Override
    public boolean verificarLogin(String correo, String contraseña) {

        String sql = "SELECT * FROM Trabajadores WHERE correo=? AND contraseña=? AND activo=TRUE";

        try (Connection conn = getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, correo);
            ps.setString(2, contraseña);
            ResultSet rs = ps.executeQuery();
            return rs.next();
        } catch (Exception e) {
            System.out.println("Error en verificarLogin: " + e.getMessage());
            return false;
        }

    }

    // Método privado para mapear un ResultSet a objeto Trabajador
    private Trabajador mapearTrabajador(ResultSet rs) throws Exception {
        Trabajador t = new Trabajador();
        t.setIdTrabajador(rs.getInt("id_trabajador"));
        t.setDni(rs.getString("dni"));
        t.setCel(rs.getString("cel"));
        t.setNombre(rs.getString("nombre"));
        t.setSeg_nombre(rs.getString("seg_nombre"));
        t.setApellido(rs.getString("apellido"));
        t.setSeg_apellido(rs.getString("seg_apellido"));
        t.setCorreo(rs.getString("correo"));
        t.setContraseña(rs.getString("contraseña"));
        t.setIdRol(rs.getInt("id_rol"));
        t.setFechaCreacion(rs.getDate("fecha_creacion"));
        t.setActivo(rs.getBoolean("activo"));
        return t;
    }

}
