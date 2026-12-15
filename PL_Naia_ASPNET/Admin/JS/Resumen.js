// ============================================================
//  RESUMEN · Dashboard con tarjetas de tiquetes y actividad reciente
//  Prefijo: res_
//  Flujo: Resumen_AlAbrir → res_CargarDashboard + res_CargarInfoInstitucion
//                           + res_CargarActividad
// ============================================================

function Resumen_AlAbrir() {
    res_CargarDashboard();
    res_CargarInfoInstitucion();
    res_CargarActividad();
}

// ==================== CARGAR DASHBOARD TICKETS ====================
function res_CargarDashboard() {
    if (!ValidarSesion()) return;

    var params = [g_InstitucionId, g_UsuarioId];

    $.ajax({
        type: "POST",
        url: "frmPanelAdmin.aspx/DashboardTickets",
        data: JSON.stringify({ obj_Parametros_JS: params }),
        contentType: "application/json; charset=utf-8",
        dataType: "json",
        success: function (r) {
            if (r.d && r.d.Error) {
                console.error("DashboardTickets: " + r.d.Error);
                $("#res_abiertos, #res_nuevos, #res_vencidos, #res_vencenHoy, #res_cerradosMes").text("!");
                return;
            }
            if (r.d && r.d.length > 0) {
                var d = r.d[0];
                $("#res_abiertos").text(d.Abiertos || '0');
                $("#res_nuevos").text(d.Nuevos || '0');
                $("#res_vencidos").text(d.Vencidos || '0');
                $("#res_vencenHoy").text(d.VencenHoy || '0');
                $("#res_cerradosMes").text(d.CerradosEsteMes || '0');

                // Renderizar gráfica donut
                res_RenderDonut(d);
            }
        },
        error: function () {
            $("#res_abiertos, #res_nuevos, #res_vencidos, #res_vencenHoy, #res_cerradosMes").text("?");
        }
    });
}

// ==================== GRAFICA DONUT ====================
var res_donutChart = null;

function res_RenderDonut(d) {
    var ctx = document.getElementById('res_chartDonut');
    if (!ctx) return;

    // Destruir gráfica anterior si existe
    if (res_donutChart) {
        res_donutChart.destroy();
    }

    var valores = [
        parseInt(d.Asignados) || 0,
        parseInt(d.Asignados) || 0,
        parseInt(d.EnProgreso) || 0,
        parseInt(d.EnEspera) || 0,
        parseInt(d.Resueltos) || 0
    ];

    res_donutChart = new Chart(ctx, {
        type: 'doughnut',
        data: {
            labels: ['Nuevos', 'Asignados', 'En progreso', 'En espera', 'Resueltos'],
            datasets: [{
                data: valores,
                backgroundColor: ['#3C4F76', '#383F51', '#DDDBF1', '#D1BEB0', '#AB9F9D'],
                borderWidth: 2,
                borderColor: '#ffffff'
            }]
        },
        options: {
            responsive: true,
            maintainAspectRatio: false,
            plugins: {
                legend: {
                    position: 'bottom',
                    labels: { padding: 15, usePointStyle: true }
                }
            },
            cutout: '55%'
        }
    });
}

// ==================== CARGAR INFO INSTITUCION ====================
function res_CargarInfoInstitucion() {
    if (!ValidarSesion()) return;

    var params = [g_InstitucionId, g_UsuarioId];

    $.ajax({
        type: "POST",
        url: "frmPanelAdmin.aspx/InfoInstitucion",
        data: JSON.stringify({ obj_Parametros_JS: params }),
        contentType: "application/json; charset=utf-8",
        dataType: "json",
        success: function (r) {
            if (r.d && r.d.Error) {
                console.error("InfoInstitucion: " + r.d.Error);
                $("#res_institucion, #res_planActual, #res_usuarios").val("Error");
                return;
            }
            if (r.d && r.d.length > 0) {
                var d = r.d[0];
                $("#res_institucion").val(d.Siglas || d.NombreInstitucion || '-');
                $("#res_planActual").val(d.NombrePlan || '-');
                $("#res_usuarios").val((d.UsuariosActivos || '0') + ' / ' + (d.MaxUsuarios || 'Ilimitado'));
            }
        },
        error: function () {
            $("#res_institucion, #res_planActual, #res_usuarios").val("-");
        }
    });
}

// ==================== CARGAR ACTIVIDAD RECIENTE ====================
function res_CargarActividad() {
    if (!ValidarSesion()) return;

    var params = [g_InstitucionId, g_UsuarioId];

    $.ajax({
        type: "POST",
        url: "frmPanelAdmin.aspx/ListarAuditoria",
        data: JSON.stringify({ obj_Parametros_JS: params }),
        contentType: "application/json; charset=utf-8",
        dataType: "json",
        success: function (r) {
            var tbody = $("#res_tbody_actividad");
            tbody.empty();

            var datos = r.d;
            if (!datos || datos.length === 0) {
                tbody.html('<tr><td colspan="5" class="admin-table__loading">Sin actividad reciente</td></tr>');
                return;
            }

            // Mostrar solo los ultimos 10 registros
            var limite = Math.min(datos.length, 10);
            for (var i = 0; i < limite; i++) {
                var d = datos[i];
                var esExitoso = d.Exitoso === "True";
                var badgeClass = esExitoso ? "badge badge--active" : "badge badge--inactive";
                var textoRes = d.Resultado || (esExitoso ? "Exitoso" : "Fallido");

                var fila = '<tr>' +
                    '<td>' + (d.FechaHora || d.Fecha || '') + '</td>' +
                    '<td>' + (d.Usuario || '') + '</td>' +
                    '<td>' + (d.AccionTexto || d.Accion || '') + '</td>' +
                    '<td>' + (d.SeccionSistema || '') + '</td>' +
                    '<td><span class="' + badgeClass + '">' + textoRes + '</span></td>' +
                    '</tr>';
                tbody.append(fila);
            }
        },
        error: function () {
            $("#res_tbody_actividad").html('<tr><td colspan="5" class="admin-table__loading">Error al cargar actividad</td></tr>');
        }
    });
}
