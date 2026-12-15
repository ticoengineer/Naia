<%@ Control Language="C#" AutoEventWireup="true" %>

<%--
    User Control: Seccion de Configuracion del panel de administracion.
    Se muestra/oculta desde Panel.js cuando el admin navega a esta seccion.
    Prefijo "cfg" en todos los IDs para evitar choques con otras secciones.
    Permite editar nombre, siglas y plan de la institucion.
--%>

<div id="seccionConfiguracion" class="admin-section">

    <!-- ====== Encabezado de la seccion ====== -->
    <div class="admin-section__header">
        <div>
            <h2 class="admin-section__title">Configuración</h2>
            <p class="admin-section__subtitle">Datos generales de la institución y plan contratado.</p>
        </div>
        <button id="btnCfgGuardar" class="btn btn--primary" type="button" onclick="cfg_Guardar()">
            Guardar cambios
        </button>
    </div>

    <!-- ====== Informacion de la Institucion ====== -->
    <div class="admin-card">
        <h3 class="admin-card__title">Información de la institución</h3>

        <div class="form__grid">
            <div class="field">
                <label class="field__label" for="cfg_nombre">Nombre <span class="required">*</span></label>
                <div class="input">
                    <input id="cfg_nombre" class="input__control" type="text" maxlength="100"
                           placeholder="Nombre de la institución" />
                </div>
            </div>

            <div class="field">
                <label class="field__label" for="cfg_siglas">Siglas <span class="required">*</span></label>
                <div class="input">
                    <input id="cfg_siglas" class="input__control" type="text" maxlength="10"
                           placeholder="Ej. UAM" />
                </div>
            </div>

            <div class="field">
                <label class="field__label" for="cfg_plan">Plan <span class="required">*</span></label>
                <div class="select">
                    <select id="cfg_plan" class="select__control">
                        <option value="">Cargando...</option>
                    </select>
                </div>
            </div>

            <div class="field">
                <label class="field__label" for="cfg_dominio">Dominio de correo</label>
                <div class="input">
                    <input id="cfg_dominio" class="input__control" type="text" disabled />
                </div>
                <p class="field__hint">No editable</p>
            </div>

            <div class="field">
                <label class="field__label" for="cfg_usuarios">Usuarios activos / Máx</label>
                <div class="input">
                    <input id="cfg_usuarios" class="input__control" type="text" disabled />
                </div>
            </div>

            <div class="field">
                <label class="field__label" for="cfg_fechaCreacion">Fecha de creación</label>
                <div class="input">
                    <input id="cfg_fechaCreacion" class="input__control" type="text" disabled />
                </div>
            </div>
        </div>
    </div>

    <!-- ====== Detalle del Plan ====== -->
    <div class="admin-card" style="margin-top: 1.5rem;">
        <h3 class="admin-card__title">Detalle del plan</h3>

        <div class="form__grid">
            <div class="field">
                <label class="field__label" for="cfg_planNombre">Plan actual</label>
                <div class="input">
                    <input id="cfg_planNombre" class="input__control" type="text" disabled />
                </div>
            </div>

            <div class="field">
                <label class="field__label" for="cfg_planMaxUsuarios">Máx usuarios</label>
                <div class="input">
                    <input id="cfg_planMaxUsuarios" class="input__control" type="text" disabled />
                </div>
            </div>

            <div class="field">
                <label class="field__label" for="cfg_planPrecio">Precio mensual</label>
                <div class="input">
                    <input id="cfg_planPrecio" class="input__control" type="text" disabled />
                </div>
            </div>
        </div>
    </div>

</div>
