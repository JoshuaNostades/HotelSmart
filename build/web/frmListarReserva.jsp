<%-- 
    Document   : frmUsuario
    Created on : 12 jul. 2025, 9:13:10 p. m.
    Author     : SOPORTE
--%>
<%@page import="entidad.Reserva"%>
<%@page import="entidad.Trabajador"%>
<%@page import="java.util.ArrayList"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
        <%@ include file="Encabezado.jsp" %>
    </head>
    <body class="min-vh-100 d-flex">
        <div class="container-fluid">
            <div class="row h-100">
                <!-- Menú lateral -->
                <div class="col-md-2 bg-dark p-4 border-end">
                    <%@ include file="Principal.jsp" %>
                </div>



                <div class="col-md-10 p-4 main-content">
                    <div class="card shadow-sm">
                        <div class="card-header bg-secondary text-white d-flex justify-content-between align-items-center">
                            <h4 class="mb-0">Informacion sobre los tipos de Roles</h4>
                            <!-- Botón con ícono -->
                            <button class="btn btn-secondary" data-bs-toggle="modal" data-bs-target="#modalNuevoTrabajador">
                                <i class="bi bi-person-plus fs-4"></i>
                            </button>

                        </div>
                        <div class="card-body">


                            
                            <div class="table-responsive">
                <table class="table table-bordered table-hover table-sm">
    <thead class="table-dark text-center align-middle">
        <tr>
            <th>ID</th>
            <th>Nombre</th>
            <th>Segundo Nombre</th>
            <th>Apellido P.</th>
            <th>Apellido M.</th>
            <th>Correo</th>
            <th>Teléfono</th>
            <th>Fecha Entrada</th>
            <th>Fecha Salida</th>
            <th>Tipo Habitación</th>
            <th>Número Personas</th>
            <th>Comentarios</th>
            <th>Acciones</th>
        </tr>
    </thead>
    <tbody>
        <%
            ArrayList<Reserva> lista = (ArrayList<Reserva>) request.getAttribute("listaReserva");
            if (lista != null) {
                for (Reserva r : lista) {
        %>
        <tr class="text-center align-middle">
            <td><%= r.getIdReserva() %></td>
            <td class="<%= (r.getNombre() == null || r.getNombre().isEmpty()) ? "bg-warning" : "" %>">
                <%= (r.getNombre() == null || r.getNombre().isEmpty()) ? "Campo vacío" : r.getNombre() %>
            </td>
            <td class="<%= (r.getApellido() == null || r.getApellido().isEmpty()) ? "bg-warning" : "" %>">
                <%= (r.getApellido() == null || r.getApellido().isEmpty()) ? "Campo vacío" : r.getApellido() %>
            </td>
            <td class="<%= (r.getApellido() == null || r.getApellido().isEmpty()) ? "bg-warning" : "" %>">
                <%= (r.getApellido() == null || r.getApellido().isEmpty()) ? "Campo vacío" : r.getApellido() %>
            </td>
            <td class="<%= (r.getApellido() == null || r.getApellido().isEmpty()) ? "bg-warning" : "" %>">
                <%= (r.getApellido() == null || r.getApellido().isEmpty()) ? "Campo vacío" : r.getApellido() %>
            </td>
            <td class="<%= (r.getCorreo() == null || r.getCorreo().isEmpty()) ? "bg-warning" : "" %>">
                <%= (r.getCorreo() == null || r.getCorreo().isEmpty()) ? "Campo vacío" : r.getCorreo() %>
            </td>
            <td class="<%= (r.getTelefono() == null || r.getTelefono().isEmpty()) ? "bg-warning" : "" %>">
                <%= (r.getTelefono() == null || r.getTelefono().isEmpty()) ? "Campo vacío" : r.getTelefono() %>
            </td>
            <td class="<%= (r.getFechaEntrada() == null) ? "bg-warning" : "" %>">
                <%= (r.getFechaEntrada() == null) ? "Campo vacío" : r.getFechaEntrada() %>
            </td>
            <td class="<%= (r.getFechaSalida() == null) ? "bg-warning" : "" %>">
                <%= (r.getFechaSalida() == null) ? "Campo vacío" : r.getFechaSalida() %>
            </td>
            <td class="<%= (r.getTipoHabitacion() == null || r.getTipoHabitacion().isEmpty()) ? "bg-warning" : "" %>">
                <%= (r.getTipoHabitacion() == null || r.getTipoHabitacion().isEmpty()) ? "Campo vacío" : r.getTipoHabitacion() %>
            </td>
            <td><%= r.getNumeroPersonas() %></td>
            <td class="<%= (r.getComentarios() == null || r.getComentarios().isEmpty()) ? "bg-warning" : "" %>">
                <%= (r.getComentarios() == null || r.getComentarios().isEmpty()) ? "Campo vacío" : r.getComentarios() %>
            </td>
            <td>
                

                <!-- Botón Eliminar -->
                <form action="ReservaServlet?action=eliminar" method="post" style="display:inline;" 
                      onsubmit="return confirm('¿Seguro que deseas eliminar esta reserva?');">
                    <input type="hidden" name="id" value="<%= r.getIdReserva() %>">
                    <button type="submit" class="btn btn-danger btn-sm">
                        <i class="bi bi-trash"></i> Eliminar
                    </button>
                </form>
            </td>
        </tr>
        <%
                }
            } else {
        %>
        <tr>
            <td colspan="13" class="text-center">No hay reservas registradas</td>
        </tr>
        <% } %>
    </tbody>
</table>

            </div>




                        </div>
                    </div>
                </div>
            </div>
        </div>
    </body>



</html>
