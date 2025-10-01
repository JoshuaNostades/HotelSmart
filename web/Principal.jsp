<%@page import="entidad.Trabajador"%>
<!-- Bootstrap 5 CSS y JS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">





<div class="d-flex flex-column p-3 bg-dark text-light" style="width: 100%; height: 100%;">


    <div href="#" class="align-items-center text-center">
        <i class="bi bi-person-circle fs-1 me-2 text-light"></i>

    </div>
    <div href="#" class="align-items-center text-center">

        <span class="fs-2 fw-semibold text-light text-center">Sistema</span>
    </div>

    <div class="text-muted mb-3 text-center fs-7 fw-semibold">

        <a class="text-light text-center">
            <%= (String) session.getAttribute("correo")%>
        </a>


    </div>
    <hr>
    <%

        String emailc = (String) session.getAttribute("correo");
        Integer rol = (Integer) session.getAttribute("idRol");
    %>
    <ul class="nav nav-pills flex-column gap-1" >


        <% if (rol != null && rol == 1) {%>
      
        <li class="nav-item">
            <a class="nav-link d-flex justify-content-between align-items-center text-light px-3 py-2"
               data-bs-toggle="collapse" href="#gestionMenu" role="button" aria-expanded="false" aria-controls="gestionMenu">
                <span><i class="bi bi-gear me-2"></i> Dashboard</span>
                <i class="bi bi-chevron-down"></i>
            </a>
            <div class="collapse" id="gestionMenu">
                <ul class="nav flex-column ms-4">
                    <li><a href="<%= request.getContextPath()%>/TrabajadorServlet?action=listar" class="nav-link text-light px-3 py-1"><i class="bi bi-chat-dots me-2"></i> Trabajadores</a></li>
                    <li><a href="<%= request.getContextPath()%>/MensajeController" class="nav-link text-light px-3 py-1"><i class="bi bi-chat-dots me-2"></i> Visualizar</a></li>

                </ul>
            </div>
        </li>

       
        <li class="nav-item">
            <a class="nav-link d-flex justify-content-between align-items-center text-light px-3 py-2"
               data-bs-toggle="collapse" href="#ticketsMenu" role="button" aria-expanded="false" aria-controls="ticketsMenu">
                <span><i class="bi bi-ticket-perforated-fill me-2"></i> Configuraciones</span>
                <i class="bi bi-chevron-down"></i>
            </a>
            <div class="collapse" id="ticketsMenu">
                <ul class="nav flex-column ms-4">

                    <li><a href="<%= request.getContextPath()%>/TrabajadorServlet?action=permisos" class="nav-link text-light px-3 py-1"><i class="bi bi-person-plus me-2"></i> Permisos</a></li>
                    <li><a href="<%= request.getContextPath()%>/RolServlet" class="nav-link text-light px-3 py-1"><i class="bi bi-clock-history me-2 text-light"></i> Roles</a></li>
                </ul>
            </div>
        </li>



        <li class="nav-item">
            <a class="nav-link d-flex justify-content-between align-items-center text-light px-3 py-2"
               data-bs-toggle="collapse" href="#reserva" role="button" aria-expanded="false" aria-controls="ticketsMenu">
                <span><i class="bi bi-ticket-perforated-fill me-2"></i> Reservas</span>
                <i class="bi bi-chevron-down"></i>
            </a>
            <div class="collapse" id="reserva">
                <ul class="nav flex-column ms-4">

                    <li><a href="<%= request.getContextPath()%>/ReservaServlet?action=listarVistaMostrar" class="nav-link text-light px-3 py-1"><i class="bi bi-person-plus me-2"></i> Listar</a></li>
                    <li><a href="<%= request.getContextPath()%>/ReservaServlet?action=listarVistaAgregar" class="nav-link text-light px-3 py-1"><i class="bi bi-clock-history me-2 text-light"></i> Agregar</a></li>
                </ul>
            </div>
        </li>

        <% }%>








        <%-- CERRAR SESIÓN: todos los roles --%>
        <li class="nav-item mt-3">
            <a href="<%= request.getContextPath()%>/CerrarSesionController" class="nav-link d-flex align-items-center px-3 py-2 text-light">
                <i class="bi bi-box-arrow-right me-2"></i> Cerrar sesión
            </a>
        </li>
    </ul>
</div>