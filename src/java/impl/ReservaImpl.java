/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package impl;

import cnx.ConexionMySQL;
import entidad.Reserva;
import java.sql.*;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

/**
 *
 * @author JOSHUA
 */
public class ReservaImpl extends ConexionMySQL {

    // INSERTAR NUEVA RESERVA
    public boolean insertarReserva(Reserva r) {
        String sql = "INSERT INTO reservas (nombre, apellido, correo, telefono, fecha_entrada, fecha_salida, tipo_habitacion, numero_personas, comentarios) "
                + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, r.getNombre());
            ps.setString(2, r.getApellido());
            ps.setString(3, r.getCorreo());
            ps.setString(4, r.getTelefono());
            ps.setDate(5, r.getFechaEntrada() != null ? new java.sql.Date(r.getFechaEntrada().getTime()) : null);
            ps.setDate(6, r.getFechaSalida() != null ? new java.sql.Date(r.getFechaSalida().getTime()) : null);

            ps.setString(7, r.getTipoHabitacion());
            ps.setInt(8, r.getNumeroPersonas());
            ps.setString(9, r.getComentarios());

            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.out.println("Error al insertar reserva: " + e.getMessage());
            return false;
        }
    }

    // LISTAR TODAS LAS RESERVAS
    public List<Reserva> listarReservas() {
        List<Reserva> lista = new ArrayList<>();
        String sql = "SELECT * FROM reservas ORDER BY fecha_registro DESC";
        try (Connection conn = getConnection(); PreparedStatement ps = conn.prepareStatement(sql); ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Reserva r = new Reserva();
                r.setIdReserva(rs.getInt("id_reserva"));
                r.setNombre(rs.getString("nombre"));
                r.setApellido(rs.getString("apellido"));
                r.setCorreo(rs.getString("correo"));
                r.setTelefono(rs.getString("telefono"));
                r.setFechaEntrada(rs.getDate("fecha_entrada")); // java.sql.Date es un java.util.Date
                r.setFechaSalida(rs.getDate("fecha_salida"));

                r.setTipoHabitacion(rs.getString("tipo_habitacion"));
                r.setNumeroPersonas(rs.getInt("numero_personas"));
                r.setComentarios(rs.getString("comentarios"));
                lista.add(r);
            }
        } catch (SQLException e) {
            System.out.println("Error al listar reservas: " + e.getMessage());
        }
        return lista;
    }

    // OBTENER RESERVA POR ID
    public Reserva obtenerPorId(int id) {
        Reserva r = null;
        String sql = "SELECT * FROM reservas WHERE id_reserva = ?";
        try (Connection conn = getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    r = new Reserva();
                    r.setIdReserva(rs.getInt("id_reserva"));
                    r.setNombre(rs.getString("nombre"));
                    r.setApellido(rs.getString("apellido"));
                    r.setCorreo(rs.getString("correo"));
                    r.setTelefono(rs.getString("telefono"));
                    r.setFechaEntrada(rs.getDate("fecha_entrada")); // directamente java.sql.Date → java.util.Date
                    r.setFechaSalida(rs.getDate("fecha_salida"));

                    r.setTipoHabitacion(rs.getString("tipo_habitacion"));
                    r.setNumeroPersonas(rs.getInt("numero_personas"));
                    r.setComentarios(rs.getString("comentarios"));
                }
            }
        } catch (SQLException e) {
            System.out.println("Error al obtener reserva por ID: " + e.getMessage());
        }
        return r;
    }

    // ELIMINAR RESERVA
    public boolean eliminarReserva(int id) {
        String sql = "DELETE FROM reservas WHERE id_reserva = ?";
        try (Connection conn = getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.out.println("Error al eliminar reserva: " + e.getMessage());
            return false;
        }
    }
}
