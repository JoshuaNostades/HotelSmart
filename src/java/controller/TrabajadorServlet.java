/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import entidad.Trabajador;
import impl.TrabajadorImpl;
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
@WebServlet(name = "TrabajadorServlet", urlPatterns = {"/TrabajadorServlet"})
public class TrabajadorServlet extends HttpServlet {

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
            out.println("<title>Servlet TrabajadorServlet</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet TrabajadorServlet at " + request.getContextPath() + "</h1>");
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

        TrabajadorImpl trabajadorDAO = new TrabajadorImpl();
        String action = request.getParameter("action");

        switch (action) {
            case "listar":
                List<Trabajador> lista = trabajadorDAO.listarTrabajadores();
                request.setAttribute("listaTrabajadores", lista);
                request.getRequestDispatcher("frmListaTrab.jsp").forward(request, response);
                break;

            case "permisos":
                List<Trabajador> listas = trabajadorDAO.listarTrabajadores();
                request.setAttribute("listaTrabajadores", listas);
                request.getRequestDispatcher("frmPermisos.jsp").forward(request, response);
                break;

            case "estado":
                int idEstado = Integer.parseInt(request.getParameter("id"));
                boolean nuevoEstado = Boolean.parseBoolean(request.getParameter("activo"));
                trabajadorDAO.cambiarEstadoTrabajador(idEstado, nuevoEstado);
                response.sendRedirect("TrabajadorServlet?action=listar");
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

        TrabajadorImpl trabajadorDAO = new TrabajadorImpl();

        String action = request.getParameter("action");

        if ("crear".equals(action)) {
            Trabajador t = new Trabajador();
            t.setDni(request.getParameter("dni"));
            t.setCel(request.getParameter("cel"));
            t.setNombre(request.getParameter("nombre"));
            t.setSeg_nombre(request.getParameter("seg_nombre"));
            t.setApellido(request.getParameter("apellido"));
            t.setSeg_apellido(request.getParameter("seg_apellido"));
            t.setCorreo(request.getParameter("correo"));
            t.setContraseña(request.getParameter("contraseña"));
            t.setIdRol(Integer.parseInt(request.getParameter("idRol")));
            t.setActivo(true);

            trabajadorDAO.crearTrabajador(t);
            response.sendRedirect("TrabajadorServlet?action=listar");
        }

        if ("editar".equals(action)) {
            Trabajador t = new Trabajador();

            t.setIdTrabajador(Integer.parseInt(request.getParameter("edit_idTrabajador")));
            t.setDni(request.getParameter("edit_dni"));
            t.setCel(request.getParameter("edit_cel"));
            t.setNombre(request.getParameter("edit_nombre"));
            t.setSeg_nombre(request.getParameter("edit_seg_nombre"));
            t.setApellido(request.getParameter("edit_apellido"));
            t.setSeg_apellido(request.getParameter("edit_seg_apellido"));
            t.setCorreo(request.getParameter("edit_correo"));
            t.setContraseña(request.getParameter("edit_pass"));

            trabajadorDAO.actualizarTrabajador(t);

            response.sendRedirect("TrabajadorServlet?action=listar");
        }

        if ("eliminar".equals(action)) {
            int idEliminar = Integer.parseInt(request.getParameter("id"));
            trabajadorDAO.eliminarTrabajador(idEliminar);
            response.sendRedirect("TrabajadorServlet?action=listar");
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
