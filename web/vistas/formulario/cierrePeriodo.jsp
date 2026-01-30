<%@page import="modelo.Periodo"%>
<%@page import="java.util.ArrayList"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="modelo.Asiento"%>
<%@page import="modelo.DetalleAsiento"%>
<%@page import="modelo.CierrePeriodo"%>
<%@page import="modelo.Cuenta"%>
<%@page import="java.text.SimpleDateFormat"%>

<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <title>Cierre de Período Contable</title>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/vistas/estilos/estilos.css">
    </head>
    <body>

        <div class="main">
            <div class="section" style="display:block; max-width:700px; margin:auto;">
                <h2>Cierre de Período Contable</h2>

                <%
                    List<Asiento> listaAsientos = (List<Asiento>) session.getAttribute("listaAsientos");
                    if (listaAsientos == null) {
                        listaAsientos = new ArrayList<>();
                    }

                    CierrePeriodo cierrePre = (CierrePeriodo) session.getAttribute("cierrePreliminar");

                    double totalDebe = cierrePre != null ? cierrePre.getTotalDebe() : 0;
                    double totalHaber = cierrePre != null ? cierrePre.getTotalHaber() : 0;
                    boolean cuadrado = cierrePre != null && cierrePre.isCuadrado();

                    SimpleDateFormat sdf = new SimpleDateFormat("dd/MM/yyyy");
                %>

                <!-- Selección de período -->
                <div style="background: #f8f9fa; padding: 15px; border-radius: 5px; margin-bottom: 20px;">
                    <h3>Período Actual</h3>
                    <label>Período Contable:</label>
                    <%
                        Periodo periodo = (Periodo) session.getAttribute("periodoActual");
                    %>

                    <select style="width: 50%;">
                        <% if (periodo != null) {%>
                        <option selected>
                            <%= sdf.format(periodo.getFechaInicio())%>
                            al
                            <%= sdf.format(periodo.getFechaFin())%>
                        </option>
                        <% } else { %>
                        <option selected>No hay período activo</option>
                        <% }%>
                    </select>


                    <div style="margin-top: 15px; padding: 10px; background: #e3f2fd; border-radius: 4px;">
                        <strong>Estado del Período:</strong> 
                        <span style="color: <%= (cierrePre != null ? "#f57c00" : "#2e7d32")%>; font-weight: bold;">
                            <%= (cierrePre != null ? "PRE-CIERRE" : "ABIERTO")%>
                        </span>
                        <br>
                        <strong>Fecha Inicio:</strong>
                        <%= periodo != null ? sdf.format(periodo.getFechaInicio()) : "-"%>
                        <br>
                        <strong>Fecha Fin:</strong>
                        <%= periodo != null ? sdf.format(periodo.getFechaFin()) : "-"%>

                        <br>
                        <strong>Total Asientos:</strong> <%= listaAsientos.size()%>
                    </div>
                </div>

                <!-- Verificación de saldos -->
                <div style="background: #fff8e1; padding: 15px; border-radius: 5px; margin-bottom: 20px;">
                    <h3>Verificación de Saldos</h3>
                    <table style="width: 60%;">
                        <tr>
                            <th>Concepto</th>
                            <th>Total</th>
                            <th>Estado</th>
                        </tr>
                        <tr>
                            <td>Suma Débitos</td>
                            <td><%= String.format("%.2f", totalDebe)%></td>
                            <td><span style="color: <%= (totalDebe == totalHaber ? "#2e7d32" : "#d32f2f")%>;">
                                    <%= (totalDebe == totalHaber ? "✓ OK" : "X ERROR")%>
                                </span></td>
                        </tr>
                        <tr>
                            <td>Suma Créditos</td>
                            <td><%= String.format("%.2f", totalHaber)%></td>
                            <td><span style="color: <%= (totalDebe == totalHaber ? "#2e7d32" : "#d32f2f")%>;">
                                    <%= (totalDebe == totalHaber ? "✓ OK" : "X ERROR")%>
                                </span></td>
                        </tr>
                        <tr>
                            <td>Diferencia</td>
                            <td><%= String.format("%.2f", totalDebe - totalHaber)%></td>
                            <td><span style="color: <%= (totalDebe == totalHaber ? "#2e7d32" : "#d32f2f")%>;">
                                    <%= (totalDebe == totalHaber ? "✓ CUADRADO" : "X NO CUADRADO")%>
                                </span></td>
                        </tr>
                    </table>
                </div>

                <!-- Botones de acción -->
                <form method="post" action="ControladorCierrePeriodo">
                    <button class="btn" name="accion" value="preCierre" style="background: #1976d2;">Generar Pre-cierre</button>
                    <button class="btn" name="accion" value="confirmarCierre" style="background: #388e3c;" <%= (cierrePre == null ? "disabled" : "")%> >Confirmar Cierre</button>
                    <button class="btn" name="accion" value="reabrirPeriodo" style="background: #f57c00;">Reabrir Período</button>
                </form>

                <!-- Nota -->
                <div style="margin-top: 15px; padding: 10px; border: 1px solid #ddd; border-radius: 4px;">
                    <strong>Nota:</strong> Una vez cerrado el período, no se podrán registrar más asientos en él.
                </div>
            </div>
        </div>
    </body>
</html>
