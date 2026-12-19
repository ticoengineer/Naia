// ============================================================
//  AUDITORIA · Seccion de solo lectura con filtros
//  Prefijo: aud_
//  Flujo: Auditoria_AlAbrir → aud_Listar → aud_RenderTabla
//         aud_Filtrar → aud_RenderTabla
// ============================================================

function Auditoria_AlAbrir() {
    aud_Listar();
}

// ==================== LISTAR ====================
function aud_Listar() {
    if (!ValidarSesion()) return;

    var params = [g_InstitucionId, g_UsuarioId];

    $.ajax({
        type: "POST",
        url: "frmPanelAdmin.aspx/ListarAuditoria",
        data: JSON.stringify({ obj_Parametros_JS: params }),
        contentType: "application/json; charset=utf-8",
        dataType: "json",
        success: function (r) {
            aud_RenderTabla(r.d);
        },
        error: function () {
            $("#aud_tbody").html('<tr><td colspan="8" class="admin-table__loading">Error al cargar auditoría</td></tr>');
        }
    });
}

// ==================== FILTRAR ====================
function aud_Filtrar() {
    if (!ValidarSesion()) return;

    var fechaInicio = $("#aud_fechaInicio").val();
    var fechaFin    = $("#aud_fechaFin").val();
    var seccion     = $("#aud_seccion").val();
    var accion      = $("#aud_accion").val();
    var resultado   = $("#aud_resultado").val();
    var filtro      = $.trim($("#aud_txtBuscar").val());

    // Si no hay filtros activos, listar todo
    if (!fechaInicio && !fechaFin && !seccion && !accion && resultado === "-1" && !filtro) {
        aud_Listar();
        return;
    }

    var params = [
        g_InstitucionId,  // [0]
        g_UsuarioId,      // [1]
        fechaInicio,      // [2] FechaInicio
        fechaFin,         // [3] FechaFin
        seccion,          // [4] SeccionSistema
        accion,           // [5] Accion
        "0",              // [6] UsuarioId (0 = todos)
        resultado,        // [7] Exitoso (-1 = todos)
        filtro            // [8] Filtro texto
    ];

    $.ajax({
        type: "POST",
        url: "frmPanelAdmin.aspx/FiltrarAuditoria",
        data: JSON.stringify({ obj_Parametros_JS: params }),
        contentType: "application/json; charset=utf-8",
        dataType: "json",
        success: function (r) {
            aud_RenderTabla(r.d);
        },
        error: function () {
            $("#aud_tbody").html('<tr><td colspan="8" class="admin-table__loading">Error al filtrar auditoría</td></tr>');
        }
    });
}

// ==================== RENDER TABLA ====================
function aud_RenderTabla(datos) {
    var tbody = $("#aud_tbody");
    tbody.empty();

    if (!datos || datos.length === 0) {
        tbody.html('<tr><td colspan="8" class="admin-table__loading">No se encontraron registros</td></tr>');
        return;
    }

    for (var i = 0; i < datos.length; i++) {
        var d = datos[i];
        var esExitoso = d.Exitoso === "True";
        var badgeClass = esExitoso ? "badge badge--active" : "badge badge--inactive";
        var textoResultado = d.Resultado || (esExitoso ? "Exitoso" : "Fallido");

        var fila = '<tr>' +
            '<td>' + (d.FechaHora || d.Fecha || '') + '</td>' +
            '<td>' + (d.Usuario || '') + '</td>' +
            '<td>' + (d.AccionTexto || d.Accion || '') + '</td>' +
            '<td>' + (d.SeccionSistema || '') + '</td>' +
            '<td>' + (d.ElementoAfectado || '') + '</td>' +
            '<td>' + (d.Detalle || '') + '</td>' +
            '<td><span class="' + badgeClass + '">' + textoResultado + '</span></td>' +
            '<td>' + (d.DireccionIp || '') + '</td>' +
            '</tr>';
        tbody.append(fila);
    }
}

// ==================== LIMPIAR FILTROS ====================
function aud_LimpiarFiltros() {
    $("#aud_fechaInicio").val('');
    $("#aud_fechaFin").val('');
    $("#aud_seccion").val('');
    $("#aud_accion").val('');
    $("#aud_resultado").val('-1');
    $("#aud_txtBuscar").val('');
    aud_Listar();
}
