<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="modelo.EnteExterno"%>
<%@page import="modelo.DocumentoFuente"%>


<%
    List<EnteExterno> entes
            = (List<EnteExterno>) session.getAttribute("listaEntes");

    List<DocumentoFuente> documentos
            = (List<DocumentoFuente>) session.getAttribute("listaDocumentos");
%>

<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <title>Registro de Transacción</title>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/vistas/estilos/estilos.css">
    </head>
    <body>

        <div class="main">
            <div class="section" style="display:block; max-width:700px; margin:auto;">
                <h2>Registro de Transacción</h2>

                <form action="${pageContext.request.contextPath}/ControladorTransaccion" method="post">
                    <input type="hidden" name="accion" value="guardar">

                    <label>Fecha:</label>
                    <input type="date" name="fecha" id="fecha" required>

                    <!-- ENTE EXTERNO -->
                    <label>Ente Externo:</label>
                    <select name="idEnteExterno" required>
                        <option value="">-- Seleccione un ente externo --</option>
                        <%
                            if (entes != null) {
                                int i = 1;
                                for (EnteExterno e : entes) {
                        %>
                        <option value="<%= i%>">
                            <%= e.getTipo()%> - <%= e.getNombre()%>
                        </option>
                        <%
                                    i++;
                                }
                            }
                        %>
                    </select>

                    <!-- DOCUMENTO FUENTE -->
                    <label>Documento Fuente:</label>
                    <select name="idDocumentoFuente" required>
                        <option value="">-- Seleccione un documento --</option>
                        <%
                            if (documentos != null) {
                                int i = 1;
                                for (DocumentoFuente d : documentos) {
                        %>
                        <option value="<%= i%>">
                            <%= d.getTipo()%> - <%= d.getNumeroDoc()%>
                        </option>
                        <%
                                    i++;
                                }
                            }
                        %>
                    </select>

                    <label>Tipo:</label>
                    <select name="tipo" required>
                        <option value="">-- Seleccione tipo --</option>
                        <option value="COMPRA">COMPRA</option>
                        <option value="VENTA">VENTA</option>
                        <option value="PAGO">PAGO</option>
                        <option value="COBRO">COBRO</option>
                    </select>

                    <label>Monto:</label>
                    <input type="number" name="monto" id="monto" step="0.01" min="0.01" max="50000" required>

                    <div style="display:flex; gap:15px; margin-top:10px;">
                        <button type="submit" class="btn">Guardar Transacción</button>

                        <a href="${pageContext.request.contextPath}/vistas/formulario/dashboard.jsp"
                           class="btn"
                           style="background:#6b7280; text-decoration:none;">
                            ⬅ Volver
                        </a>
                    </div>
                </form>

                <%
                    if ("1".equals(request.getAttribute("ok"))) {
                %>
                <p style="color:green; font-weight:bold;">✔ Transacción guardada correctamente</p>
                <%
                    }
                %>
            </div>
        </div>

        <!-- Scripts -->
        <script>
            document.querySelector('form').addEventListener('submit', function (event) {
                // Referencias a los campos
                const inputMonto = document.getElementById('monto');
                const inputFecha = document.getElementById('fecha');

                // --- VALIDACIÓN DE MONTO ---
                const monto = parseFloat(inputMonto.value);
                if (monto <= 0 || monto > 50000) {
                    alert("El monto debe ser mayor a 0 y no puede exceder los 50,000.00");
                    event.preventDefault(); // Detiene el envío
                    return;
                }

                // --- VALIDACIÓN DE FECHAS ---
                const fechaSeleccionada = new Date(inputFecha.value + 'T00:00:00'); // Evita desfase horario
                const hoy = new Date();
                hoy.setHours(0, 0, 0, 0); // Solo comparar fechas, no horas

                // 1. No transacciones futuras
                if (fechaSeleccionada > hoy) {
                    alert("No se permiten transacciones con fechas futuras.");
                    event.preventDefault();
                    return;
                }

                // 2. No menor a 3 meses (90 días aprox para precisión contable)
                const haceTresMeses = new Date();
                haceTresMeses.setMonth(hoy.getMonth() - 3);
                haceTresMeses.setHours(0, 0, 0, 0);

                if (fechaSeleccionada < haceTresMeses) {
                    alert("La fecha no puede ser mayor a 3 meses de antigüedad.");
                    event.preventDefault();
                    return;
                }

                // --- OTRAS VALIDACIONES (Campos vacíos) ---
                const selectEnte = document.querySelector('select[name="idEnteExterno"]');
                const selectDoc = document.querySelector('select[name="idDocumentoFuente"]');
                const selectTipo = document.querySelector('select[name="tipo"]');

                if (selectEnte.value === "" || selectDoc.value === "" || selectTipo.value === "") {
                    alert("Por favor, complete todos los selectores obligatorios.");
                    event.preventDefault();
                    return;
                }
            });

            // Bloquear visualmente fechas en el calendario del navegador
            window.onload = function () {
                const inputFecha = document.getElementById('fecha');
                const hoy = new Date();
                const haceTresMeses = new Date();
                haceTresMeses.setMonth(hoy.getMonth() - 3);

                // Formato YYYY-MM-DD para el atributo 'min' y 'max'
                const formatDate = (date) => date.toISOString().split('T')[0];

                inputFecha.max = formatDate(hoy);
                inputFecha.min = formatDate(haceTresMeses);
            };
        </script>


    </body>
</html>