<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Ente Externo</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/vistas/estilos/estilos.css">
</head>
<body>

<div class="main">
    <div class="section" style="display:block; max-width:700px; margin:auto;">
        <h2>Ente Externo</h2>

        <form id="formEnte"
              action="${pageContext.request.contextPath}/ControladorEnteExterno"
              method="post">

            <input type="hidden" name="accion" value="guardar">

            <label>Nombre:</label>
            <input type="text" id="nombre" name="nombre"
                   placeholder="Ej: Juan Pérez"
                   required
                   pattern="[A-Za-zÁÉÍÓÚáéíóúñÑ ]{3,}">
            <small id="errorNombre" class="error"></small>

            <label>Identificación:</label>
            <input type="text" id="identificacion" name="identificacion"
                   placeholder="Ej: 0102030405"
                   required
                   maxlength="13"
                   pattern="[0-9]{10,13}">
            <small id="errorIdentificacion" class="error"></small>

            <label>Tipo:</label>
            <select id="tipo" name="tipo" required>
                <option value="">-- Seleccione tipo --</option>
                <option value="CLIENTE">CLIENTE</option>
                <option value="PROVEEDOR">PROVEEDOR</option>
                <option value="BANCO">BANCO</option>
            </select>
            <small id="errorTipo" class="error"></small>

            <div style="display:flex; gap:15px; margin-top:10px;">
                <button type="submit" class="btn">Guardar Ente</button>

                <a href="${pageContext.request.contextPath}/vistas/formulario/dashboard.jsp"
                   class="btn"
                   style="background:#6b7280; text-decoration:none; display:flex; align-items:center; justify-content:center;">
                    ⬅ Volver
                </a>
            </div>
        </form>

        <%
            if ("1".equals(request.getAttribute("ok"))) {
        %>
        <p style="color:green; font-weight:bold;">
            ✔ Ente externo guardado correctamente
        </p>
        <%
            }
        %>
    </div>
</div>

<script>
document.getElementById("formEnte").addEventListener("submit", function(e) {
    let valido = true;

    const nombre = document.getElementById("nombre");
    const identificacion = document.getElementById("identificacion");
    const tipo = document.getElementById("tipo");

    document.querySelectorAll(".error").forEach(el => el.innerText = "");

    // Validar nombre
    if (!nombre.value.match(/^[A-Za-zÁÉÍÓÚáéíóúñÑ ]{3,}$/)) {
        document.getElementById("errorNombre").innerText =
            "El nombre debe contener solo letras (mín. 3 caracteres)";
        valido = false;
    }

    // Validar identificación
    if (!validarIdentificacionEC(identificacion.value)) {
        document.getElementById("errorIdentificacion").innerText =
            "Cédula o RUC ecuatoriano inválido";
        valido = false;
    }

    // Validar tipo
    if (tipo.value === "") {
        document.getElementById("errorTipo").innerText =
            "Debe seleccionar un tipo";
        valido = false;
    }

    if (!valido) {
        e.preventDefault();
    }
});

function validarIdentificacionEC(id) {
    if (!/^[0-9]{10,13}$/.test(id)) return false;

    // Validar cédula
    if (id.length === 10) {
        return validarCedula(id);
    }

    // Validar RUC persona natural (termina en 001)
    if (id.length === 13) {
        return validarCedula(id.substring(0, 10)) && id.endsWith("001");
    }

    return false;
}

function validarCedula(cedula) {
    const provincia = parseInt(cedula.substring(0,2));
    if (provincia < 1 || provincia > 24) return false;

    let suma = 0;
    for (let i = 0; i < 9; i++) {
        let num = parseInt(cedula[i]);
        if (i % 2 === 0) {
            num *= 2;
            if (num > 9) num -= 9;
        }
        suma += num;
    }

    const verificador = (10 - (suma % 10)) % 10;
    return verificador === parseInt(cedula[9]);
}
</script>

<style>
.error {
    color: red;
    font-size: 0.85em;
}
</style>

</body>
</html>
