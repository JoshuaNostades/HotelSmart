/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import entidad.Reserva;
import impl.ReservaImpl;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.util.List;

/**
 *
 * @author JOSHUA
 */
@WebServlet(name = "ReservaServlet", urlPatterns = {"/ReservaServlet"})
public class ReservaServlet extends HttpServlet {

    /**
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code>
     * methods.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            /* TODO output your page here. You may use following sample code. */
            out.println("<!DOCTYPE html>");
            out.println("<html>");
            out.println("<head>");
            out.println("<title>Servlet ReservaServlet</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet ReservaServlet at " + request.getContextPath() + "</h1>");
            out.println("</body>");
            out.println("</html>");
        }
    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        
        ReservaImpl lst = new ReservaImpl();
        String action = request.getParameter("action");

        switch (action) {
            case "listarVistaAgregar":
                
                request.getRequestDispatcher("frmReserva.jsp").forward(request, response);
                break;
                
            case "listarVistaMostrar":
                List<Reserva> lista = lst.listarReservas();
                request.setAttribute("listaReserva", lista);
                request.getRequestDispatcher("frmListarReserva.jsp").forward(request, response);
                break;

            default:
                response.sendRedirect("trabajadores.jsp");
                break;
        }
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        
        ReservaImpl lst = new ReservaImpl();
        String action = request.getParameter("action");

        switch (action) {
        case "agregar":
            // Crear nueva reserva
            Reserva r = new Reserva();
            r.setNombre(request.getParameter("nombre"));
            r.setApellido(request.getParameter("apellido"));
            r.setCorreo(request.getParameter("correo"));
            r.setTelefono(request.getParameter("telefono"));

            // Convertir fechas de String a java.util.Date
            try {
                String fechaEntradaStr = request.getParameter("fecha_entrada");
                String fechaSalidaStr = request.getParameter("fecha_salida");
                java.text.SimpleDateFormat sdf = new java.text.SimpleDateFormat("yyyy-MM-dd");
                r.setFechaEntrada((fechaEntradaStr != null && !fechaEntradaStr.isEmpty()) ? sdf.parse(fechaEntradaStr) : null);
                r.setFechaSalida((fechaSalidaStr != null && !fechaSalidaStr.isEmpty()) ? sdf.parse(fechaSalidaStr) : null);
            } catch (java.text.ParseException e) {
                e.printStackTrace();
                request.setAttribute("error", "Fecha inválida");
                request.getRequestDispatcher("frmReserva.jsp").forward(request, response);
                return;
            }

            r.setTipoHabitacion(request.getParameter("habitacion"));
            r.setNumeroPersonas(Integer.parseInt(request.getParameter("personas")));
            r.setComentarios(request.getParameter("comentarios"));

            // Insertar en la base de datos
            boolean guardado = lst.insertarReserva(r);
            if (guardado) {
                request.setAttribute("exito", "Reserva agregada correctamente");
            } else {
                request.setAttribute("error", "No se pudo agregar la reserva");
            }

            // Listar todas las reservas para mostrar en la JSP
            request.setAttribute("listaReserva", lst.listarReservas());
            request.getRequestDispatcher("frmReserva.jsp").forward(request, response);
            break;
            
            case "eliminar":
                try {
                    int idReserva = Integer.parseInt(request.getParameter("id"));
                    boolean eliminado = lst.eliminarReserva(idReserva);

                    if (eliminado) {
                        request.setAttribute("exito", "Reserva eliminada correctamente");
                    } else {
                        request.setAttribute("error", "No se pudo eliminar la reserva");
                    }

                    // Refrescar la lista de reservas
                    request.setAttribute("listaReserva", lst.listarReservas());
                    request.getRequestDispatcher("frmListarReserva.jsp").forward(request, response);

                } catch (NumberFormatException e) {
                    e.printStackTrace();
                    request.setAttribute("error", "ID de reserva inválido");
                    request.getRequestDispatcher("frmListarReserva.jsp").forward(request, response);
                }
                break;

        default:
            response.sendRedirect("trabajadores.jsp");
            break;
    }
        
        
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
