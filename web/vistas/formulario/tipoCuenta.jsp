<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <title>Tipo de Cuenta</title>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/vistas/estilos/estilos.css">
    </head>
    <body>

        <div class="main">
            <div class="section" style="display:block;">

                <h2>Tipo de Cuenta</h2>

                <form action="${pageContext.request.contextPath}/ControladorTipoCuenta" method="post" style="max-width:500px; margin:auto;">

                    <label>Tipo:</label>
                    <select name="tipo" required>
                        <option value="">-- Seleccione un tipo --</option>
                        <option>1.1 ACTIVO CORRIENTE</option>
                        <option>1.2 ACTIVO NO CORRIENTE</option>
                        <option>2.1 PASIVO CORRIENTE</option>
                        <option>3.1 CAPITAL</option>
                    </select>

                    <label>Estado:</label>
                    <select name="estado" required>
                        <option value="">-- Seleccione estado --</option>
                        <option>ACTIVO</option>
                        <option>INACTIVO</option>
                    </select>

                    <!-- Botones alineados -->
                    <div style="display:flex; gap:15px; justify-content:flex-start; margin-top:10px;">
                        <button type="submit" class="btn">Guardar</button>
                        <a href="dashboard.jsp" class="btn" style="background:#6b7280; text-decoration:none; display:flex; align-items:center; justify-content:center;">
                            ⬅ Volver
                        </a>
                    </div>

                </form>


            </div>
        </div>
    </body>
</html>
