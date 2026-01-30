<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <title>Plan de Cuentas</title>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/vistas/estilos/estilos.css">
    </head>
    <body>

        <div class="main">
            <div class="section" style="display:block; max-width:700px; margin:auto;">
                <h2>Plan de Cuentas</h2>
                <p><strong>Seleccione una cuenta predeterminada o registre una nueva cuenta manual</strong></p>

                <form action="${pageContext.request.contextPath}/ControladorCuenta" method="post" id="formSeleccion">
                    <input type="hidden" name="accion" value="seleccionar">

                    <label>Cuenta Predeterminada:</label>
                    <select name="codigoCuenta" id="cuentaExistente" required>
                        <option value="">-- Seleccione una cuenta --</option>
                        <option disabled>1.1 ACTIVO CORRIENTE</option>
                        <option value="1.1.1|CAJA|DEUDORA|1.1 ACTIVO CORRIENTE">1.1.1 CAJA</option>
                        <option value="1.1.2|BANCO|DEUDORA|1.1 ACTIVO CORRIENTE">1.1.2 BANCO</option>
                        <option value="1.1.3|CUENTAS POR COBRAR CLIENTES|DEUDORA|1.1 ACTIVO CORRIENTE">1.1.3 CUENTAS POR COBRAR CLIENTES</option>
                        <option value="1.1.4|DOCUMENTOS POR COBRAR|DEUDORA|1.1 ACTIVO CORRIENTE">1.1.4 DOCUMENTOS POR COBRAR</option>
                        <option value="1.1.5|INVENTARIOS|DEUDORA|1.1 ACTIVO CORRIENTE">1.1.5 INVENTARIOS</option>
                        <option value="1.1.7|GASTOS Y PAGOS ANTICIPADOS|DEUDORA|1.1 ACTIVO CORRIENTE">1.1.7 GASTOS Y PAGOS ANTICIPADOS</option>

                        <option disabled>1.2 ACTIVO NO CORRIENTE</option>
                        <option value="1.2.1|PROPIEDADES, PLANTA Y EQUIPOS|DEUDORA|1.2 ACTIVO NO CORRIENTE">1.2.1 PROPIEDADES, PLANTA Y EQUIPOS</option>
                        <option value="1.2.2|MUEBLES DE OFICINA|DEUDORA|1.2 ACTIVO NO CORRIENTE">1.2.2 MUEBLES DE OFICINA</option>
                        <option value="1.2.3|DEPREC. ACUMULADA P.P.E.|ACREEDORA|1.2 ACTIVO NO CORRIENTE">1.2.3 DEPREC. ACUMULADA P.P.E.</option>
                        <option value="1.2.4|DEPREC. ACUMULADA MUEBLES DE OFIC.|ACREEDORA|1.2 ACTIVO NO CORRIENTE">1.2.4 DEPREC. ACUMULADA MUEBLES DE OFIC.</option>

                        <option disabled>2.1 PASIVO CORRIENTE</option>
                        <option value="2.1.1|CUENTAS POR PAGAR PROVEEDORES|ACREEDORA|2.1 PASIVO CORRIENTE">2.1.1 CUENTAS POR PAGAR PROVEEDORES</option>
                        <option value="2.1.2|SALARIOS POR PAGAR|ACREEDORA|2.1 PASIVO CORRIENTE">2.1.2 SALARIOS POR PAGAR</option>
                        <option value="2.1.4|ANTICIPOS DE CLIENTES|ACREEDORA|2.1 PASIVO CORRIENTE">2.1.4 ANTICIPOS DE CLIENTES</option>

                        <option disabled>3.1 CAPITAL O PATRIMONIO</option>
                        <option value="3.1.1|CAPITAL SOCIAL|ACREEDORA|3.1 CAPITAL O PATRIMONIO">3.1.1 CAPITAL SOCIAL</option>
                        <option value="3.1.4|RESULTADOS DEL PERIODO|ACREEDORA|3.1 CAPITAL O PATRIMONIO">3.1.4 RESULTADOS DEL PERIODO</option>

                        <option disabled>4.1 INGRESOS</option>
                        <option value="4.1.1|VENTAS/SERVICIOS|ACREEDORA|4.1 INGRESOS">4.1.1 VENTAS/SERVICIOS</option>

                        <option disabled>5.1 COSTOS</option>
                        <option value="5.1.1|COSTO DE VENTAS|DEUDORA|5.1 COSTOS">5.1.1 COSTO DE VENTAS</option>

                        <option disabled>6.1 GASTOS</option>
                        <option value="6.1.1|SUELDOS Y SALARIOS|DEUDORA|6.1 GASTOS">6.1.1 SUELDOS Y SALARIOS</option>
                        <option value="6.1.2|ARRIENDOS|DEUDORA|6.1 GASTOS">6.1.2 ARRIENDOS</option>
                        <option value="6.1.3|MANTENIMIENTO|DEUDORA|6.1 GASTOS">6.1.3 MANTENIMIENTO</option>
                        <option value="6.1.4|SUMINISTROS|DEUDORA|6.1 GASTOS">6.1.4 SUMINISTROS</option>
                        <option value="6.1.6|INTERESES|DEUDORA|6.1 GASTOS">6.1.6 INTERESES</option>
                    </select>

                    <br>
                    <div style="display:flex; gap:15px; margin-top:10px;">
                        <button type="submit" class="btn">Seleccionar Cuenta</button>
                    </div>
                </form>

                <hr>

                <form action="${pageContext.request.contextPath}/ControladorCuenta" method="post" id="formManual">
                    <input type="hidden" name="accion" value="guardar">

                    <h3>Registrar Cuenta Manual</h3>

                    <label>Cuenta Padre:</label>
                    <select name="cuentaPadre" id="cuentaPadre" required>
                        <option value="">-- Seleccione --</option>
                        <option value="1.1 ACTIVO CORRIENTE">1.1 ACTIVO CORRIENTE</option>
                        <option value="1.2 ACTIVO NO CORRIENTE">1.2 ACTIVO NO CORRIENTE</option>
                        <option value="2.1 PASIVO CORRIENTE">2.1 PASIVO CORRIENTE</option>
                        <option value="2.2 PASIVO NO CORRIENTE">2.2 PASIVO NO CORRIENTE</option>
                        <option value="3.1 CAPITAL O PATRIMONIO">3.1 CAPITAL O PATRIMONIO</option>
                        <option value="4.1 INGRESOS">4.1 INGRESOS</option>
                        <option value="5.1 COSTOS">5.1 COSTOS</option>
                        <option value="6.1 GASTOS">6.1 GASTOS</option>
                    </select>

                    <label>Código Cuenta:</label>
                    <input type="text" name="codigo" id="codigo" placeholder="Ej: 1.1.9" required>

                    <label>Nombre Cuenta:</label>
                    <input type="text" name="nombre" id="nombre" placeholder="Ej: Caja Chica" required>

                    <label>Naturaleza:</label>
                    <select name="naturaleza" id="naturaleza" required>
                        <option value="">-- Seleccione --</option>
                        <option value="DEUDORA">DEUDORA</option>
                        <option value="ACREEDORA">ACREEDORA</option>
                    </select>

                    <div style="display:flex; gap:15px; margin-top:10px;">
                        <button type="submit" class="btn" id="btnAgregar">Agregar Cuenta</button>
                        <a href="${pageContext.request.contextPath}/vistas/formulario/dashboard.jsp" 
                           class="btn" 
                           style="background:#6b7280; text-decoration:none; display:flex; align-items:center; justify-content:center;">
                            ⬅ Volver
                        </a>
                    </div>
                </form>

                <% if ("1".equals(request.getParameter("ok"))) { %>
                <p style="color:green; font-weight:bold; margin-top:10px;">✔ Cuenta guardada correctamente</p>
                <% }%>
            </div>
        </div>

        <script>
            document.addEventListener('DOMContentLoaded', () => {
                const formManual = document.getElementById('formManual');
                const selectExistente = document.getElementById('cuentaExistente');

                const selectPadre = document.getElementById('cuentaPadre');
                const inputCodigo = document.getElementById('codigo');
                const inputNombre = document.getElementById('nombre');
                const selectNaturaleza = document.getElementById('naturaleza');

                // Almacenar el historial de lo ingresado en esta sesión
                let historialCodigos = [];
                let historialNombres = [];

                formManual.addEventListener('submit', (e) => {
                    const codigo = inputCodigo.value.trim();
                    const nombre = inputNombre.value.trim().toUpperCase();
                    const padre = selectPadre.value;
                    const naturaleza = selectNaturaleza.value;

                    // 1. VALIDACIÓN DE CAMPOS VACÍOS
                    if (!padre || !codigo || !nombre || !naturaleza) {
                        e.preventDefault();
                        alert("❌ Por favor, complete todos los campos.");
                        return;
                    }

                    // 2. BLOQUEO DE RE-INGRESO EN SESIÓN
                    if (historialCodigos.includes(codigo)) {
                        e.preventDefault();
                        alert(`❌ El código "${codigo}" ya fue ingresado en esta sesión.`);
                        return;
                    }
                    if (historialNombres.includes(nombre)) {
                        e.preventDefault();
                        alert(`❌ El nombre "${nombre}" ya fue ingresado en esta sesión.`);
                        return;
                    }

                    // 3. VALIDACIÓN DE NIVELES (MÁXIMO 3)
                    const partesCodigo = codigo.split('.');
                    if (partesCodigo.length > 3 || codigo.endsWith('.')) {
                        e.preventDefault();
                        alert("❌ Código inválido o supera los 3 niveles (Ej: 1.1.1).");
                        return;
                    }

                    // 4. VALIDACIÓN DE NOMBRE (SOLO LETRAS Y Ñ)
                    const regexSoloLetrasYEnie = /^[A-ZÑ ]+$/;
                    if (!regexSoloLetrasYEnie.test(nombre)) {
                        e.preventDefault();
                        alert("❌ El nombre solo permite letras y Ñ.");
                        return;
                    }

                    // 5. VALIDACIÓN DE DUPLICADOS EN EL SELECT EXISTENTE
                    let existeEnLista = false;
                    Array.from(selectExistente.options).forEach(option => {
                        const texto = option.text.toUpperCase();
                        if (texto.includes(codigo) || texto.includes(nombre)) {
                            existeEnLista = true;
                        }
                    });

                    if (existeEnLista) {
                        e.preventDefault();
                        alert("❌ Error: Los datos ya existen en el Plan de Cuentas actual.");
                        return;
                    }

                    // 6. VALIDACIÓN DE JERARQUÍA
                    const prefijoPadre = padre.split(' ')[0]; // Obtiene "1.1" de "1.1 ACTIVO CORRIENTE"
                    if (!codigo.startsWith(prefijoPadre + ".")) {
                        e.preventDefault();
                        alert(`❌ El código debe iniciar con el prefijo del padre: "${prefijoPadre}."`);
                        return;
                    }
                    // 7. VALIDACIÓN DE NATURALEZA
                    // Definir deudores (Activos, Costos, Gastos)
                    const esGrupoDeudor = padre.startsWith("1") || padre.startsWith("5") || padre.startsWith("6");
                    // Definir acreedores (Pasivos, Patrimonio, Ingresos)
                    const esGrupoAcreedor = padre.startsWith("2") || padre.startsWith("3") || padre.startsWith("4");

                    if (esGrupoDeudor && naturaleza !== "DEUDORA") {
                        e.preventDefault();
                        alert("❌ Error: Las cuentas de Activos (1), Costos (5) o Gastos (6) deben ser de naturaleza DEUDORA.");
                        return;
                    }

                    if (esGrupoAcreedor && naturaleza !== "ACREEDORA") {
                        e.preventDefault();
                        alert("❌ Error: Las cuentas de Pasivo (2), Patrimonio (3) e Ingresos (4) deben ser de naturaleza ACREEDORA.");
                        return;
                    }

                    // Si pasa todas las validaciones, se agregan al historial antes de enviar
                    historialCodigos.push(codigo);
                    historialNombres.push(nombre);

                    // El formulario se enviará normalmente al ControladorCuenta
                    alert("✅ La cuenta fue creada correctamente.");
                });
            });
        </script>
    </body>
</html>