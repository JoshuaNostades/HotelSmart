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
                            <h4 class="mb-0">Registrar Reserva</h4>
                            <!-- Botón con ícono -->
                            <button class="btn btn-secondary" data-bs-toggle="modal" data-bs-target="#modalNuevoTrabajador">
                                <i class="bi bi-person-plus fs-4"></i>
                            </button>

                        </div>
                        <div class="card-body">




                            <form action="ReservaServlet?action=agregar" method="post">

                                <!-- Nombre del cliente -->
                                <div class="mb-3">
                                    <label for="nombre" class="form-label">Nombre del Cliente</label>
                                    <input type="text" class="form-control" id="nombre" name="nombre" placeholder="Ingrese el nombre completo" required>
                                </div>

                                <!-- Apellido del cliente -->
                                <div class="mb-3">
                                    <label for="apellido" class="form-label">Apellido del Cliente</label>
                                    <input type="text" class="form-control" id="apellido" name="apellido" placeholder="Ingrese el apellido" required>
                                </div>

                                <!-- Correo electrónico -->
                                <div class="mb-3">
                                    <label for="correo" class="form-label">Correo Electrónico</label>
                                    <input type="email" class="form-control" id="correo" name="correo" placeholder="ejemplo@correo.com" required>
                                </div>

                                <!-- Teléfono -->
                                <div class="mb-3">
                                    <label for="telefono" class="form-label">Teléfono</label>
                                    <input type="tel" class="form-control" id="telefono" name="telefono" placeholder="Ingrese el número de contacto" required>
                                </div>

                                <!-- Fecha de entrada y salida -->
                                <div class="row mb-3">
                                    <div class="col-md-6">
                                        <label for="fecha_entrada" class="form-label">Fecha de Entrada</label>
                                        <input type="date" class="form-control" id="fecha_entrada" name="fecha_entrada" required>
                                    </div>
                                    <div class="col-md-6">
                                        <label for="fecha_salida" class="form-label">Fecha de Salida</label>
                                        <input type="date" class="form-control" id="fecha_salida" name="fecha_salida" required>
                                    </div>
                                </div>

                                <!-- Tipo de habitación -->
                                <div class="mb-3">
                                    <label for="habitacion" class="form-label">Tipo de Habitación</label>
                                    <select class="form-select" id="habitacion" name="habitacion" required>
                                        <option value="">Seleccione</option>
                                        <option value="individual">Individual</option>
                                        <option value="doble">Doble</option>
                                        <option value="suite">Suite</option>
                                        <option value="familiar">Familiar</option>
                                    </select>
                                </div>

                                <!-- Número de personas -->
                                <div class="mb-3">
                                    <label for="personas" class="form-label">Número de Personas</label>
                                    <input type="number" class="form-control" id="personas" name="personas" min="1" max="10" required>
                                </div>

                                <!-- Comentarios / Observaciones -->
                                <div class="mb-3">
                                    <label for="comentarios" class="form-label">Comentarios</label>
                                    <textarea class="form-control" id="comentarios" name="comentarios" rows="3" placeholder="Ingrese algún comentario u observación (opcional)"></textarea>
                                </div>

                                <!-- Botón de envío -->
                                <div class="text">
                                    <button type="submit" class="btn btn-primary btn-lg">Registrar Reserva</button>
                                </div>

                            </form>
                        </div>
                    </div>
                </div>



            </div>
        </div>

    </body>



</html>
