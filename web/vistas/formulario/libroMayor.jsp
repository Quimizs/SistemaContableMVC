<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="modelo.Asiento"%>
<%@page import="modelo.DetalleAsiento"%>
<%@page import="modelo.Cuenta"%>
<%@page import="java.text.SimpleDateFormat"%>
<%@page import="java.util.Date"%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Libro Mayor</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/vistas/estilos/estilos.css">
</head>
<body>

<div class="main">
    <div class="section" style="display:block; max-width:800px; margin:auto;">
        <h2>Libro Mayor</h2>

        <form method="get">
            <label>Cuenta</label>
            <select name="idCuenta" onchange="this.form.submit()">
                <option value="0">-- Todas las cuentas --</option>
                <%
                    List<Cuenta> planCuentas = (List<Cuenta>) session.getAttribute("planCuentas");
                    String paramId = request.getParameter("idCuenta");
                    int selectedId = paramId != null ? Integer.parseInt(paramId) : 0;

                    if (planCuentas != null) {
                        for (Cuenta c : planCuentas) {
                %>
                <option value="<%=c.getId()%>" <%= (c.getId() == selectedId ? "selected" : "")%>>
                    <%= c.getCodigo()%> - <%= c.getNombre()%> (<%= c.getCuentaPadre()%>)
                </option>
                <%
                        }
                    }
                %>
            </select>
        </form>

        <table border="1" cellpadding="5" cellspacing="0" width="100%">
            <thead>
                <tr>
                    <th>Fecha</th>
                    <th>Descripción</th>
                    <th>Debe</th>
                    <th>Haber</th>
                    <th>Saldo</th>
                </tr>
            </thead>
            <tbody>
                <%
                    List<Asiento> asientos = (List<Asiento>) session.getAttribute("listaAsientos");
                    double saldo = 0;
                    SimpleDateFormat sdf = new SimpleDateFormat("dd/MM/yyyy");

                    boolean hayFilas = false;
                    boolean errorValores = false;
                    Date ultimaFecha = null;

                    if (asientos != null && !asientos.isEmpty()) {

                        for (Asiento a : asientos) {

                            // Validar orden cronológico
                            if (ultimaFecha != null && a.getFecha().before(ultimaFecha)) {
                                errorValores = true;
                            }
                            ultimaFecha = a.getFecha();

                            if (a.getDetalles() != null) {
                                for (DetalleAsiento d : a.getDetalles()) {

                                    if (selectedId == 0 || d.getIdCuenta() == selectedId) {
                                        hayFilas = true;

                                        double debe = d.getDebe();
                                        double haber = d.getHaber();

                                        // Validar valores negativos
                                        if (debe < 0 || haber < 0) {
                                            errorValores = true;
                                        }

                                        saldo += debe - haber;
                %>
                <tr>
                    <td><%= sdf.format(a.getFecha()) %></td>
                    <td><%= a.getDescripcion() %></td>
                    <td style="text-align:right"><%= String.format("%.2f", debe) %></td>
                    <td style="text-align:right"><%= String.format("%.2f", haber) %></td>
                    <td style="text-align:right"><%= String.format("%.2f", saldo) %></td>
                </tr>
                <%
                                    }
                                }
                            }
                        }
                    }

                    if (!hayFilas) {
                %>
                <tr>
                    <td colspan="5">No hay movimientos para la cuenta seleccionada.</td>
                </tr>
                <%
                    }
                %>
            </tbody>
        </table>

        <%
            if (errorValores) {
        %>
        <p style="color:red; font-weight:bold; margin-top:10px;">
            ❌ Advertencia: Existen inconsistencias en el Libro Mayor
            (orden de fechas o valores inválidos).
        </p>
        <%
            } else if (hayFilas) {
        %>
        <p style="color:green; font-weight:bold; margin-top:10px;">
            ✔ Libro Mayor consistente y validado.
        </p>
        <%
            }
        %>

    </div>
</div>

</body>
</html>
