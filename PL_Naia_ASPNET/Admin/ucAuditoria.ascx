<%@ Control Language="C#" AutoEventWireup="true" %>

<%--
    User Control: Seccion de Auditoria del panel de administracion.
    Se muestra/oculta desde Panel.js cuando el admin navega a esta seccion.
    Prefijo "aud" en todos los IDs para evitar choques con otras secciones.
    Solo lectura: lista y filtra registros de auditoria.
--%>

<div id="seccionAuditoria" class="admin-section">

    <!-- ====== Encabezado de la seccion ====== -->
    <div class="admin-section__header">
        <div>
            <h2 class="admin-section__title">Auditoría</h2>
            <p class="admin-section__subtitle">Registro de todas las acciones realizadas en el sistema.</p>
        </div>
    </div>

    <!-- ====== Filtros ====== -->
    <div class="admin-search">
        <div class="admin-filters">
            <div class="admin-filters__row">

                <div class="field">
                    <label class="field__label" for="aud_fechaInicio">Desde</label>
                    <div class="input">
                        <input id="aud_fechaInicio" class="input__control" type="date" />
                    </div>
                </div>

                <div class="field">
                    <label class="field__label" for="aud_fechaFin">Hasta</label>
                    <div class="input">
                        <input id="aud_fechaFin" class="input__control" type="date" />
                    </div>
                </div>

                <div class="field">
                    <label class="field__label" for="aud_seccion">Sección</label>
                    <div class="select">
                        <select id="aud_seccion" class="select__control">
                            <option value="">-- Todas --</option>
                            <option value="Tiquetes">Tiquetes</option>
                            <option value="Usuarios">Usuarios</option>
                            <option value="Catálogos">Catálogos</option>
                            <option value="Configuración">Configuración</option>
                            <option value="Seguridad">Seguridad</option>
                        </select>
                    </div>
                </div>

                <div class="field">
                    <label class="field__label" for="aud_accion">Acción</label>
                    <div class="select">
                        <select id="aud_accion" class="select__control">
                            <option value="">-- Todas --</option>
                            <option value="Crear">Crear</option>
                            <option value="Actualizar">Actualizar</option>
                            <option value="Desactivar">Desactivar</option>
                            <option value="Asignar">Asignar</option>
                            <option value="CambiarEstado">Cambio de estado</option>
                            <option value="InicioSesion">Inicio de sesión</option>
                            <option value="CierreSesion">Cierre de sesión</option>
                        </select>
                    </div>
                </div>

                <div class="field">
                    <label class="field__label" for="aud_resultado">Resultado</label>
                    <div class="select">
                        <select id="aud_resultado" class="select__control">
                            <option value="-1">-- Todos --</option>
                            <option value="1">Exitoso</option>
                            <option value="0">Fallido</option>
                        </select>
                    </div>
                </div>

                <div class="field">
                    <label class="field__label" for="aud_txtBuscar">Buscar</label>
                    <div class="input input--search">
                        <input id="aud_txtBuscar" class="input__control" type="text"
                               placeholder="Buscar por usuario, detalle..." />
                    </div>
                </div>

            </div>

            <div class="admin-filters__actions">
                <button type="button" class="btn btn--primary" onclick="aud_Filtrar()">Filtrar</button>
                <button type="button" class="btn btn--secondary" onclick="aud_LimpiarFiltros()">Limpiar</button>
            </div>
        </div>
    </div>

    <!-- ====== Tabla de auditoria ====== -->
    <div class="admin-table-wrapper">
        <table class="admin-table" id="tblAuditoria">
            <thead>
                <tr>
                    <th>Fecha/Hora</th>
                    <th>Usuario</th>
                    <th>Acción</th>
                    <th>Sección</th>
                    <th>Elemento</th>
                    <th>Detalle</th>
                    <th>Resultado</th>
                    <th>IP</th>
                </tr>
            </thead>
            <tbody id="aud_tbody">
                <tr>
                    <td colspan="8" class="admin-table__loading">Cargando auditoría...</td>
                </tr>
            </tbody>
        </table>
    </div>

</div>
