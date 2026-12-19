<%@ Control Language="C#" AutoEventWireup="true" %>

<%--
    User Control: Seccion de Resumen (Dashboard) del panel de administracion.
    Se muestra/oculta desde Panel.js cuando el admin navega a esta seccion.
    Prefijo "res" en todos los IDs para evitar choques con otras secciones.
    Muestra: tarjetas de tiquetes + usuarios activos vs plan + actividad reciente.
--%>

<div id="seccionResumen" class="admin-section">

    <!-- ====== Encabezado de la seccion ====== -->
    <div class="admin-section__header">
        <div>
            <h2 class="admin-section__title">Resumen</h2>
            <p class="admin-section__subtitle">Vista general del sistema: tiquetes, usuarios y actividad reciente.</p>
        </div>
    </div>

    <!-- ====== Tarjetas de tiquetes ====== -->
    <div class="dashboard-grid" id="res_tarjetas">

        <div class="dashboard-card dashboard-card--dusk">
            <div class="dashboard-card__value" id="res_abiertos">-</div>
            <div class="dashboard-card__label">Abiertos</div>
        </div>

        <div class="dashboard-card dashboard-card--info">
            <div class="dashboard-card__value" id="res_nuevos">-</div>
            <div class="dashboard-card__label">Nuevos</div>
        </div>

        <div class="dashboard-card dashboard-card--danger">
            <div class="dashboard-card__value" id="res_vencidos">-</div>
            <div class="dashboard-card__label">Vencidos</div>
        </div>

        <div class="dashboard-card dashboard-card--warn">
            <div class="dashboard-card__value" id="res_vencenHoy">-</div>
            <div class="dashboard-card__label">Vencen hoy</div>
        </div>

        <div class="dashboard-card dashboard-card--success">
            <div class="dashboard-card__value" id="res_cerradosMes">-</div>
            <div class="dashboard-card__label">Cerrados este mes</div>
        </div>

    </div>

    <!-- ====== Gráfica donut de tiquetes ====== -->
    <div class="admin-card" style="margin-bottom: 1.5rem;">
        <h3 class="admin-card__title">Tiquetes abiertos por estado</h3>
        <div style="position: relative; height: 280px; max-width: 320px; margin: 0 auto;">
            <canvas id="res_chartDonut"></canvas>
        </div>
    </div>

    <!-- ====== Tarjeta de usuarios vs plan ====== -->
    <div class="admin-card" style="margin-bottom: 1.5rem;">
        <h3 class="admin-card__title">Usuarios activos vs plan</h3>
        <div class="form__grid">
            <div class="field">
                <label class="field__label">Institución</label>
                <div class="input">
                    <input id="res_institucion" class="input__control" type="text" disabled />
                </div>
            </div>
            <div class="field">
                <label class="field__label">Plan actual</label>
                <div class="input">
                    <input id="res_planActual" class="input__control" type="text" disabled />
                </div>
            </div>
            <div class="field">
                <label class="field__label">Usuarios activos / Límite</label>
                <div class="input">
                    <input id="res_usuarios" class="input__control" type="text" disabled />
                </div>
            </div>
        </div>
    </div>

    <!-- ====== Actividad reciente ====== -->
    <div class="admin-section__header" style="margin-bottom: 1rem;">
        <div>
            <h3 class="admin-section__title" style="font-size: 1.1rem;">Actividad reciente</h3>
        </div>
    </div>

    <div class="admin-table-wrapper">
        <table class="admin-table" id="tblResumenActividad">
            <thead>
                <tr>
                    <th>Fecha/Hora</th>
                    <th>Usuario</th>
                    <th>Acción</th>
                    <th>Sección</th>
                    <th>Resultado</th>
                </tr>
            </thead>
            <tbody id="res_tbody_actividad">
                <tr>
                    <td colspan="5" class="admin-table__loading">Cargando actividad...</td>
                </tr>
            </tbody>
        </table>
    </div>

</div>
