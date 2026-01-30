<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="modelo.Transaccion" %>

<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <title>Asiento Diario</title>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/vistas/estilos/estilos.css">
    </head>
    <body>

        <div class="main">
            <div class="section" style="display:block; max-width:800px; margin:auto;">
                <h2>Asiento Diario</h2>
                <%
                    if ("1".equals(request.getParameter("periodoCerrado"))) {
                %>
                <p style="color:red; font-weight:bold; text-align:center;">
                    ❌ El período contable está cerrado. No se pueden registrar asientos.
                </p>
                <%
                    }
                %>

                <form action="${pageContext.request.contextPath}/ControladorAsiento"
                      method="post"
                      onsubmit="return validarAsiento()">

                    <input type="hidden" name="accion" value="guardar">

                    <!-- ================= DATOS GENERALES ================= -->

                    <label>Transacción:</label>
                    <select name="idTransaccion" required>
                        <option value="">-- Seleccione una transacción --</option>

                        <%
                            List<Transaccion> transacciones
                                    = (List<Transaccion>) session.getAttribute("listaTransacciones");

                            if (transacciones != null) {
                                int i = 1;
                                for (Transaccion t : transacciones) {
                        %>
                        <option value="<%= i%>">
                            <%= t.getTipo()%> -
                            Ente ID: <%= t.getIdEnteExterno()%> -
                            <%= t.getFecha()%>
                        </option>

                        <%
                                    i++;
                                }
                            }
                        %>
                    </select>


                    <!-- ================= LINEA DE ASIENTO ================= -->

                    <div class="lineaAsiento">

                        <label>Tipo de Cuenta:</label>
                        <select id="tipoCuenta" required>
                            <option value="">-- Seleccione --</option>
                            <option value="ACTIVO">ACTIVO</option>
                            <option value="PASIVO">PASIVO</option>
                            <option value="PATRIMONIO">PATRIMONIO</option>
                            <option value="INGRESO">INGRESO</option>
                            <option value="GASTO">GASTO</option>
                        </select>

                        <label>Cuenta:</label>
                        <select id="idCuenta" required>
                            <option value="">-- Seleccione cuenta --</option>
                            <option value="1">CAJA</option>
                            <option value="2">BANCOS</option>
                            <option value="3">PROVEEDORES</option>
                            <option value="4">CAPITAL SOCIAL</option>
                        </select>

                        <label>Debe:</label>
                        <input type="number" id="debe" step="0.01">

                        <label>Haber:</label>
                        <input type="number" id="haber" step="0.01">

                        <button type="button" class="btn" onclick="agregarLinea()">Agregar línea</button>
                    </div>

                    <br>

                    <!-- ================= TABLA ================= -->

                    <table id="tablaAsiento">
                        <thead>
                            <tr>
                                <th>Cuenta</th>
                                <th>Debe</th>
                                <th>Haber</th>
                                <th>Acción</th>
                            </tr>
                        </thead>
                        <tbody></tbody>
                        <tfoot>
                            <tr>
                                <th>TOTAL</th>
                                <th id="totalDebe">0.00</th>
                                <th id="totalHaber">0.00</th>
                                <th></th>
                            </tr>
                        </tfoot>
                    </table>

                    <br>
                    <button class="btn" type="submit">Guardar Asiento</button>

                </form>
            </div>
        </div>

        <!-- ================= SCRIPT ================= -->

        <script>
            function agregarLinea() {

                var tipoCuenta = document.getElementById("tipoCuenta");
                var cuenta = document.getElementById("idCuenta");
                var debe = document.getElementById("debe");
                var haber = document.getElementById("haber");

                // Validaciones básicas
                if (tipoCuenta.value === "") {
                    alert("Seleccione el tipo de cuenta");
                    return;
                }

                if (cuenta.value === "") {
                    alert("Seleccione una cuenta");
                    return;
                }

                if (debe.value === "" && haber.value === "") {
                    alert("Debe ingresar un valor en Debe o Haber");
                    return;
                }

                if (debe.value !== "" && haber.value !== "") {
                    alert("❌ No puede ingresar Debe y Haber al mismo tiempo");
                    return;
                }

                if ((debe.value !== "" && parseFloat(debe.value) <= 0) ||
                        (haber.value !== "" && parseFloat(haber.value) <= 0)) {
                    alert("❌ Los valores deben ser mayores a cero");
                    return;
                }

                var tbody = document.querySelector("#tablaAsiento tbody");
                var fila = document.createElement("tr");

                var debeValor = debe.value === "" ? 0 : parseFloat(debe.value).toFixed(2);
                var haberValor = haber.value === "" ? 0 : parseFloat(haber.value).toFixed(2);

                fila.innerHTML =
                        "<td>" + cuenta.options[cuenta.selectedIndex].text + "</td>" +
                        "<td>" + debeValor + "</td>" +
                        "<td>" + haberValor + "</td>" +
                        "<td><button type='button' onclick='eliminarLinea(this)'>X</button></td>" +
                        "<input type='hidden' name='tipoCuenta' value='" + tipoCuenta.value + "'>" +
                        "<input type='hidden' name='idCuenta' value='" + cuenta.value + "'>" +
                        "<input type='hidden' name='debe' value='" + debeValor + "'>" +
                        "<input type='hidden' name='haber' value='" + haberValor + "'>";

                tbody.appendChild(fila);

                tipoCuenta.value = "";
                cuenta.value = "";
                debe.value = "";
                haber.value = "";

                calcularTotales();
            }

            function eliminarLinea(btn) {
                btn.closest("tr").remove();
                calcularTotales();
            }

            function calcularTotales() {
                var totalDebe = 0;
                var totalHaber = 0;

                document.querySelectorAll("input[name='debe']").forEach(function (e) {
                    totalDebe += parseFloat(e.value);
                });

                document.querySelectorAll("input[name='haber']").forEach(function (e) {
                    totalHaber += parseFloat(e.value);
                });

                document.getElementById("totalDebe").innerText = totalDebe.toFixed(2);
                document.getElementById("totalHaber").innerText = totalHaber.toFixed(2);
            }

            function validarAsiento() {

                // Validar transacción
                var transaccion = document.querySelector("select[name='idTransaccion']").value;
                if (transaccion === "") {
                    alert("Debe seleccionar una transacción");
                    return false;
                }

                // Validar que haya líneas
                var filas = document.querySelectorAll("#tablaAsiento tbody tr");
                if (filas.length === 0) {
                    alert("Debe agregar al menos una línea al asiento");
                    return false;
                }

                var debe = parseFloat(document.getElementById("totalDebe").innerText);
                var haber = parseFloat(document.getElementById("totalHaber").innerText);

                if (debe !== haber) {
                    alert("❌ El asiento no cuadra: Debe ≠ Haber");
                    return false;
                }

                if (debe === 0) {
                    alert("❌ El asiento no puede ser cero");
                    return false;
                }

                return confirm("¿Está seguro de guardar el asiento contable?");
            }
        </script>


    </body>
</html>
