<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="modelo.Asiento"%>
<%@page import="modelo.DetalleAsiento"%>
<%@page import="modelo.Cuenta"%>

<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <title>Libro Diario</title>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/vistas/estilos/estilos.css">
    </head>
    <body>

        <div class="main">
            <div class="section" style="display:block; max-width:900px; margin:auto;">
                <h2>Libro Diario</h2>

                <table border="1" cellpadding="5" cellspacing="0" width="100%">
                    <thead>
                        <tr>
                            <th>Fecha</th>
                            <th>Referencia</th>
                            <th>Cuenta</th>
                            <th>Tipo Cuenta</th>
                            <th>Descripción</th>
                            <th>Debe</th>
                            <th>Haber</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            List<Asiento> asientos = (List<Asiento>) request.getAttribute("asientos");
                            double totalDebe = 0;
                            double totalHaber = 0;
                            boolean asientoDescudrado = false;

                            if (asientos != null && !asientos.isEmpty()) {
                                for (Asiento a : asientos) {

                                    double debeAsiento = 0;
                                    double haberAsiento = 0;

                                    for (DetalleAsiento d : a.getDetalles()) {
                                        Cuenta c = d.getCuenta();

                                        // Validación valores negativos
                                        if (d.getDebe() < 0 || d.getHaber() < 0) {
                                            asientoDescudrado = true;
                                        }

                                        debeAsiento += d.getDebe();
                                        haberAsiento += d.getHaber();

                                        totalDebe += d.getDebe();
                                        totalHaber += d.getHaber();
                        %>
                        <tr>
                            <td><%= a.getFecha()%></td>
                            <td><%= a.getReferencia()%></td>
                            <td><%= c.getNombre()%></td>
                            <td><%= c.getCuentaPadre()%></td>
                            <td><%= a.getDescripcion()%></td>
                            <td style="text-align:right"><%= d.getDebe()%></td>
                            <td style="text-align:right"><%= d.getHaber()%></td>
                        </tr>
                        <%
                            }

                            // Validación: asiento descuadrado
                            if (debeAsiento != haberAsiento) {
                                asientoDescudrado = true;
                        %>
                        <tr style="background:#fee2e2; color:#991b1b;">
                            <td colspan="7">
                                ⚠ Asiento <strong><%= a.getReferencia()%></strong> DESCUDRADO
                                (Debe: <%= debeAsiento%> / Haber: <%= haberAsiento%>)
                            </td>
                        </tr>
                        <%
                                }
                            }
                        } else {
                        %>
                        <tr>
                            <td colspan="7">No hay registros de asientos aún.</td>
                        </tr>
                        <%
                            }
                        %>
                    </tbody>

                    <tfoot>
                        <tr>
                            <th colspan="5" style="text-align:right">TOTAL GENERAL</th>
                            <th style="text-align:right"><%= totalDebe%></th>
                            <th style="text-align:right"><%= totalHaber%></th>
                        </tr>
                    </tfoot>
                </table>

                <%
                    // Mostrar mensajes SOLO si hay asientos
                    // Validación global
                    if (asientos != null && !asientos.isEmpty()) {

                        if (totalDebe != totalHaber || asientoDescudrado) {
                %>
                <p style="color:red; font-weight:bold; margin-top:10px;">
                    ❌ ERROR CONTABLE: Existen asientos descuadrados o el Debe no coincide con el Haber.
                </p>
                <%
                } else {
                %>
                <p style="color:green; font-weight:bold; margin-top:10px;">
                    ✔ Libro Diario correcto y cuadrado.
                </p>
                <%
                        }

                    }
                %>

            </div>
        </div>

    </body>
</html>
