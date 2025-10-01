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
                            <h4 class="mb-0">Informacion sobre los tipos de Roles</h4>
                            <!-- Botón con ícono -->
                            <button class="btn btn-secondary" data-bs-toggle="modal" data-bs-target="#modalNuevoTrabajador">
                                <i class="bi bi-person-plus fs-4"></i>
                            </button>

                        </div>
                        <div class="card-body">


                            <div class="container py-5">
                                <h2 class="text-center mb-4 fw-bold">📌 Roles del Sistema</h2>
                                <div class="row g-4">

                                    <!-- ADMINISTRADOR -->
                                    <div class="col-md-4">
                                        <div class="card shadow-sm p-3 role-card bg-light">
                                            <div class="card-body text-center">
                                                <i class="bi bi-person-badge-fill fs-1 text-primary"></i>
                                                <h5 class="card-title mt-2">Administrador</h5>
                                                <p class="card-text">
                                                    Usuario con privilegios totales, puede registrar trabajadores y gestionar el sistema.
                                                </p>
                                            </div>
                                        </div>
                                    </div>

                                    <!-- RECEPCIONISTA -->
                                    <div class="col-md-4">
                                        <div class="card shadow-sm p-3 role-card bg-light">
                                            <div class="card-body text-center">
                                                <i class="bi bi-person-lines-fill fs-1 text-success"></i>
                                                <h5 class="card-title mt-2">Recepcionista</h5>
                                                <p class="card-text">
                                                    Encargado de reservas y atención a huéspedes, gestiona las solicitudes de los clientes.
                                                </p>
                                            </div>
                                        </div>
                                    </div>

                                    <!-- MANTENIMIENTO -->
                                    <div class="col-md-4">
                                        <div class="card shadow-sm p-3 role-card bg-light">
                                            <div class="card-body text-center">
                                                <i class="bi bi-tools fs-1 text-warning"></i>
                                                <h5 class="card-title mt-2">Mantenimiento</h5>
                                                <p class="card-text">
                                                    Responsable de servicios internos del hotel y mantenimiento de las instalaciones.
                                                </p>
                                            </div>
                                        </div>
                                    </div>

                                </div>
                            </div>




                        </div>
                    </div>
                </div>
            </div>
        </div>
    </body>



</html>
