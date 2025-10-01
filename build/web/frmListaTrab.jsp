<%-- 
    Document   : frmUsuario
    Created on : 12 jul. 2025, 9:13:10 p. m.
    Author     : SOPORTE
--%>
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
                            <h4 class="mb-0">Lista de Trabajadores</h4>
                            <!-- Botón con ícono -->
                            <button class="btn btn-secondary" data-bs-toggle="modal" data-bs-target="#modalNuevoTrabajador">
                                <i class="bi bi-person-plus fs-4"></i>
                            </button>

                        </div>
                        <div class="card-body">
                            <table class="table table-bordered table-hover table-sm">
                                <thead class="table-dark text-center align-middle">
                                    <tr>
                                        <th>ID</th>
                                        <th>DNI</th>
                                        <th>Celular</th>
                                        <th>Nombre</th>
                                        <th>Segundo Nombre</th>
                                        <th>Apellido P.</th>
                                        <th>Apellido M.</th>
                                        <th>Correo</th>
                                        <th>Rol</th>
                                        <th>Fecha Creación</th>
                                        <th>Estado</th>
                                        <th>Acciones</th>

                                    </tr>
                                </thead>
                                <tbody>
                                    <%
                                        ArrayList<Trabajador> lista = (ArrayList<Trabajador>) request.getAttribute("listaTrabajadores");
                                        if (lista != null) {
                                            for (Trabajador u : lista) {
                                    %>

                                    <tr class="text-center align-middle">
                                        <td><%= u.getIdTrabajador()%></td>
                                        <td><%= u.getDni()%></td>
                                        <td><%= u.getCel()%></td>
                                        <td><%= u.getNombre()%></td>
                                        <td><%= u.getSeg_nombre()%></td>
                                        <td><%= u.getApellido()%></td>
                                        <td><%= u.getSeg_apellido()%></td>
                                        <td><%= u.getCorreo()%></td>
                                        <td><%= u.getIdRol()%></td>
                                        <td><%= u.getFechaCreacion()%></td>
                                        <td><%= u.isActivo() ? "Activo" : "Inactivo"%></td>

                                        <td>
                                            <!-- Botón Editar -->
                                            <form action="TrabajadorServlet?action=editar" method="post" style="display:inline;">
                                                <input type="hidden" name="id" value="<%= u.getIdTrabajador()%>">
                                                <button type="button" 
                                                        class="btn btn-warning btn-sm btnEditar" 
                                                        data-bs-toggle="modal" 
                                                        data-bs-target="#modalEditar"
                                                        data-id="<%= u.getIdTrabajador()%>"
                                                        data-dni="<%= u.getDni()%>"
                                                        data-cel="<%= u.getCel()%>"
                                                        data-nombre="<%= u.getNombre()%>"
                                                        data-seg-nombre="<%= u.getSeg_nombre()%>"
                                                        data-apellido="<%= u.getApellido()%>"
                                                        data-seg-apellido="<%= u.getSeg_apellido()%>"
                                                        data-correo="<%= u.getCorreo()%>"
                                                        data-pass="<%= u.getContraseña()%>"
                                                        >
                                                    <i class="bi bi-pencil"></i>
                                                </button>
                                            </form>

                                            <!-- Botón Eliminar -->
                                            <form action="TrabajadorServlet?action=eliminar" method="post" style="display:inline;" 
                                                  onsubmit="return confirm('¿Seguro que deseas eliminar este trabajador?');">
                                                <input type="hidden" name="id" value="<%= u.getIdTrabajador()%>">
                                                <button type="submit" name="accion" value="eliminar" class="btn btn-danger btn-sm">
                                                    <i class="bi bi-trash"></i> Eliminar
                                                </button>
                                            </form>
                                        </td>
                                    </tr>

                                    <!-- Modal Editar -->
                                <div class="modal fade" id="modalEditar" tabindex="-1" aria-hidden="true">
                                    <div class="modal-dialog modal-lg">
                                        <div class="modal-content">

                                            <div class="modal-header bg-warning text-white">
                                                <h5 class="modal-title">Editar Trabajador</h5>
                                                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                                            </div>

                                            <form action="TrabajadorServlet?action=editar" method="post">

                                                

                                                <div class="modal-body">
                                                    
                                                    <div class="col-md-6 mb-3">
                                                            
                                                            <input type="hidden" id="edit_idTrabajador" name="edit_idTrabajador" value="<%= u.getIdTrabajador()%>">

                                                        </div>
                                                    <div class="row">

                                                        

                                                        <div class="col-md-6 mb-3">
                                                            <label>DNI</label>
                                                            <input type="text" class="form-control" id="edit_dni" name="edit_dni">
                                                        </div>
                                                        <div class="col-md-6 mb-3">
                                                            <label>Celular</label>
                                                            <input type="text" class="form-control" id="edit_cel" name="edit_cel">
                                                        </div>
                                                        <div class="col-md-6 mb-3">
                                                            <label>Nombre</label>
                                                            <input type="text" class="form-control" id="edit_nombre" name="edit_nombre">
                                                        </div>
                                                        <div class="col-md-6 mb-3">
                                                            <label>Segundo Nombre</label>
                                                            <input type="text" class="form-control" id="edit_seg_nombre" name="edit_seg_nombre">
                                                        </div>
                                                        <div class="col-md-6 mb-3">
                                                            <label>Apellido Paterno</label>
                                                            <input type="text" class="form-control" id="edit_apellido" name="edit_apellido">
                                                        </div>
                                                        <div class="col-md-6 mb-3">
                                                            <label>Apellido Materno</label>
                                                            <input type="text" class="form-control" id="edit_seg_apellido" name="edit_seg_apellido">
                                                        </div>
                                                        <div class="col-md-6 mb-3">
                                                            <label>Correo</label>
                                                            <input type="email" class="form-control" id="edit_correo" name="edit_correo">
                                                        </div>
                                                        
                                                        <div class="col-md-6 mb-3">
                                                            <label>Contraseña</label>
                                                            <input type="password" class="form-control" id="edit_pass" name="edit_pass">
                                                        </div>


                                                    </div>
                                                </div>

                                                <div class="modal-footer">
                                                    <button type="submit" class="btn btn-success">Guardar Cambios</button>
                                                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancelar</button>
                                                </div>
                                            </form>
                                        </div>
                                    </div>
                                </div>

                                <%
                                    }
                                } else {
                                %>
                                </tbody>
                                <% }%>
                            </table>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </body>

    <!-- Modal -->
    <div class="modal fade" id="modalNuevoTrabajador" tabindex="-1" aria-labelledby="modalNuevoTrabajadorLabel" aria-hidden="true">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">

                <!-- Header -->
                <div class="modal-header bg-secondary text-white">
                    <h5 class="modal-title" id="modalNuevoTrabajadorLabel">Agregar Nuevo Trabajador</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Cerrar"></button>
                </div>

                <!-- Body con el formulario -->
                <div class="modal-body">
                    <form action="TrabajadorServlet?action=crear" method="post">
                        <input type="hidden" name="accion" value="agregar">

                        <div class="row g-3">
                            <div class="col-md-6">
                                <label class="form-label">DNI</label>
                                <input type="text" class="form-control" name="dni" required>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Celular</label>
                                <input type="text" class="form-control" name="cel" required>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Nombre</label>
                                <input type="text" class="form-control" name="nombre" required>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Segundo Nombre</label>
                                <input type="text" class="form-control" name="seg_nombre">
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Apellido Paterno</label>
                                <input type="text" class="form-control" name="apellido" required>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Apellido Materno</label>
                                <input type="text" class="form-control" name="seg_apellido">
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Correo</label>
                                <input type="email" class="form-control" name="correo" required>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Contraseña</label>
                                <input type="password" class="form-control" name="contraseña" required>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Rol</label>
                                <select class="form-select" name="idRol" required>
                                    <option value="">Seleccione...</option>
                                    <option value="1">Administrador</option>
                                    <option value="2">Recepcionista</option>
                                    <option value="3">Mantenimiento</option>
                                </select>
                            </div>
                        </div>

                        <!-- Footer con botones -->
                        <div class="modal-footer mt-3">
                            <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancelar</button>
                            <button type="submit" class="btn btn-primary">Guardar</button>
                        </div>
                    </form>
                </div>

            </div>
        </div>
    </div>



    <script>
        document.addEventListener("DOMContentLoaded", function () {
            var modalEditar = document.getElementById('modalEditar');

            modalEditar.addEventListener('show.bs.modal', function (event) {
                var button = event.relatedTarget;

                // Obtener valores desde data-atributos
                document.getElementById('edit_idTrabajador').value = button.getAttribute('data-id');
                document.getElementById('edit_dni').value = button.getAttribute('data-dni');
                document.getElementById('edit_cel').value = button.getAttribute('data-cel');
                document.getElementById('edit_nombre').value = button.getAttribute('data-nombre');
                document.getElementById('edit_seg_nombre').value = button.getAttribute('data-seg-nombre');
                document.getElementById('edit_apellido').value = button.getAttribute('data-apellido');
                document.getElementById('edit_seg_apellido').value = button.getAttribute('data-seg-apellido');
                document.getElementById('edit_correo').value = button.getAttribute('data-correo');
                document.getElementById('edit_pass').value = button.getAttribute('data-pass');
                
                
            });
        });
    </script>


</html>
