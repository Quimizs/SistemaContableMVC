<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <title>Documento Fuente</title>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/vistas/estilos/estilos.css">
    </head>
    <body>

        <div class="main">
            <div class="section" style="display:block; max-width:700px; margin:auto;">
                <h2>Documento Fuente</h2>

                <form action="${pageContext.request.contextPath}/ControladorDocumentoFuente" method="post">
                    <input type="hidden" name="accion" value="guardar">

                    <!-- TIPO DOCUMENTO -->
                    <label>Tipo Documento:</label>
                    <input 
                        type="text" 
                        name="tipo"
                        placeholder="Ej: Factura, Nota de Venta"
                        required
                        minlength="3"
                        maxlength="30"
                        pattern="[A-Za-zÁÉÍÓÚáéíóúÑñ ]+"
                        title="Solo letras, mínimo 3 caracteres">

                    <!-- NUMERO DOCUMENTO -->
                    <label>Número Documento:</label>
                    <input 
                        type="text" 
                        name="numeroDoc"
                        placeholder="Ej: 001-001-000123"
                        required
                        maxlength="20"
                        pattern="[0-9\-]+"
                        title="Solo números y guiones">

                    <!-- FECHA EMISIÓN -->
                    <label>Fecha Emisión:</label>
                    <input 
                        type="date" 
                        name="fechaEmision"
                        required
                        max="<%= java.time.LocalDate.now()%>">

                    <div style="display:flex; gap:15px; margin-top:15px;">
                        <button type="submit" class="btn">Guardar Documento</button>

                        <a href="${pageContext.request.contextPath}/vistas/formulario/dashboard.jsp"
                           class="btn"
                           style="background:#6b7280; text-decoration:none; display:flex; align-items:center; justify-content:center;">
                            ⬅ Volver
                        </a>
                    </div>
                </form>

                <!-- MENSAJES -->
                <%
                    if ("1".equals(request.getAttribute("ok"))) {
                %>
                <p style="color:green; font-weight:bold;">✔ Documento fuente guardado correctamente</p>
                <%
                } else if ("0".equals(request.getAttribute("ok"))) {
                %>
                <p style="color:red; font-weight:bold;">✖ Error: datos inválidos o documento duplicado</p>
                <%
                    }
                %>

            </div>
        </div>

    </body>
</html>
