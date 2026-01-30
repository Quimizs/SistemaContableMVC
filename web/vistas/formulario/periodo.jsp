<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <title>Periodo Contable</title>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/vistas/estilos/estilos.css">
    </head>
    <body>

        <div class="main">
            <div class="section" style="display:block; max-width:700px; margin:auto;">
                <h2>Periodo Contable</h2>

                <%-- Agregado id="formPeriodo" para la validación --%>
                <form id="formPeriodo" action="${pageContext.request.contextPath}/ControladorPeriodo" method="post" style="max-width:500px; margin:auto;">

                    <div class="form-group">
                        <label>Fecha Inicio:</label>
                        <%-- Agregado id="fechaInicio" --%>
                        <input type="date" name="inicio" id="fechaInicio" required>
                    </div>

                    <div class="form-group">
                        <label>Fecha Fin:</label>
                        <%-- Agregado id="fechaFin" --%>
                        <input type="date" name="fin" id="fechaFin" required>
                    </div>

                    <div class="form-group">
                        <label>Estado:</label>
                        <%-- Agregado id="estado" --%>
                        <select name="estado" id="estado" required>
                            <option value="">-- Seleccione --</option>
                            <option value="ABIERTO">ABIERTO</option>
                            <option value="CERRADO">CERRADO</option>
                        </select>
                    </div>

                    <div style="display:flex; gap:15px; justify-content:flex-start; margin-top:10px;">
                        <button type="submit" class="btn">Guardar</button>
                        <a href="${pageContext.request.contextPath}/vistas/formulario/dashboard.jsp" 
                           class="btn" 
                           style="background:#6b7280; text-decoration:none; display:flex; align-items:center; justify-content:center;">
                            ⬅ Volver
                        </a>
                    </div>
                </form>
            </div>
        </div>

        <script>
            document.getElementById('formPeriodo').addEventListener('submit', function (event) {
                const selectEstado = document.getElementById('estado');
                const inputInicio = document.getElementById('fechaInicio');
                const inputFin = document.getElementById('fechaFin');

                const estado = selectEstado.value;
                const fechaInicioStr = inputInicio.value;
                const fechaFinStr = inputFin.value;

                // Obtenemos el año actual del sistema
                const anioActual = new Date().getFullYear();

                // 1. Validaciones de existencia básica
                if (!fechaInicioStr || !fechaFinStr || !estado) {
                    alert("❌ Error: Todos los campos son obligatorios.");
                    event.preventDefault();
                    return;
                }

                // Convertir strings a objetos Date (usando T00:00:00 para evitar problemas de zona horaria)
                const fInicio = new Date(fechaInicioStr + "T00:00:00");
                const fFin = new Date(fechaFinStr + "T00:00:00");
                const anioInicio = fInicio.getFullYear();
                const anioFin = fFin.getFullYear();

                // 2. Validación: Solo periodos de un año completo (01/01 al 31/12)
                const esPrimerDia = fInicio.getMonth() === 0 && fInicio.getDate() === 1;
                const esUltimoDia = fFin.getMonth() === 11 && fFin.getDate() === 31;

                if (anioInicio !== anioFin || !esPrimerDia || !esUltimoDia) {
                    alert("❌ Error: El periodo debe ser de un año completo (del 01 de enero al 31 de diciembre).");
                    event.preventDefault();
                    return;
                }

                // 4. Validación: Máximo 3 años posteriores al actual
                if (anioInicio > anioActual + 3) {
                    alert("❌ Error: Solo se permiten periodos hasta el año " + (anioActual + 3) + ".");
                    event.preventDefault();
                    return;
                }

                // 5. Validación de Estado según el año
                if (anioInicio === anioActual && estado !== "ABIERTO") {
                    alert("❌ Error: El periodo del año en curso debe iniciarse como ABIERTO.");
                    event.preventDefault();
                    return;
                }

                if (anioInicio > anioActual && estado !== "CERRADO") {
                    alert("❌ Error: Los periodos futuros deben crearse con estado CERRADO.");
                    event.preventDefault();
                    return;
                }

                // Está todo bien
                agregarALista(fechaInicioStr, fechaFinStr, estado);
                alert("✅ ¡Éxito! El periodo contable ha sido creado correctamente.");
                this.reset();
            });
        </script>

    </body>
</html>