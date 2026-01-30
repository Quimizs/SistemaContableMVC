<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="modelo.Cuenta"%>
<%@page import="modelo.Asiento"%>
<%@page import="modelo.Periodo"%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Dashboard Contable</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/vistas/estilos/estilos.css">
</head>
<body>

<aside class="sidebar">
    <h2>📘 Contabilidad</h2>

    <a href="${pageContext.request.contextPath}/vistas/formulario/periodo.jsp">Periodo Contable</a>
    <a href="${pageContext.request.contextPath}/vistas/formulario/tipoCuenta.jsp">Tipo de Cuenta</a>
    <a href="${pageContext.request.contextPath}/vistas/formulario/planCuentas.jsp">Plan de Cuentas</a>
    <a href="${pageContext.request.contextPath}/vistas/formulario/enteExterno.jsp">Ente Externo</a>
    <a href="${pageContext.request.contextPath}/vistas/formulario/documentoFuente.jsp">Documento Fuente</a>

    <hr>

    <a href="${pageContext.request.contextPath}/vistas/formulario/transaccion.jsp">Transacción</a>
    <a href="${pageContext.request.contextPath}/vistas/formulario/asientoDiario.jsp">Asiento Diario</a>
    <a href="${pageContext.request.contextPath}/vistas/formulario/libroDiario.jsp">Libro Diario</a>
    <a href="${pageContext.request.contextPath}/vistas/formulario/libroMayor.jsp">Libro Mayor</a>
    <a href="${pageContext.request.contextPath}/vistas/formulario/cierrePeriodo.jsp">Cierre de Período</a>
</aside>

<div class="main">
<div class="dashboard">

    <h1>📊 Panel de Control Contable</h1>
    <p>Resumen general del estado del sistema</p>

    <%
        Periodo periodo = (Periodo) session.getAttribute("periodoActual");
        List<Cuenta> cuentas = (List<Cuenta>) session.getAttribute("planCuentas");
        List<Asiento> asientos = (List<Asiento>) session.getAttribute("listaAsientos");

        int totalCuentas = (cuentas != null) ? cuentas.size() : 0;
        int totalAsientos = (asientos != null) ? asientos.size() : 0;
    %>

    <div class="cards">

        <div class="card">
            <h3>📅 Período Contable</h3>
            <p><%= (periodo != null ? periodo.getEstado() : "No definido") %></p>
        </div>

        <div class="card">
            <h3>📘 Plan de Cuentas</h3>
            <p><strong><%= totalCuentas %></strong> cuentas registradas</p>
        </div>

        <div class="card">
            <h3>🧾 Asientos Contables</h3>
            <p><strong><%= totalAsientos %></strong> asientos registrados</p>
        </div>

        <div class="card">
            <h3>🔒 Cierre Contable</h3>
            <p>Gestión del período contable</p>
        </div>

    </div>

</div>
</div>

</body>
</html>
