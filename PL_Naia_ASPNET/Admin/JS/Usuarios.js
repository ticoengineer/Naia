// ==================== USUARIOS ====================

var usr_esEdicion = false;
var usr_roles = [];       // cache de roles para cambio dinamico
var usr_tiposId = [];     // cache de tipos de identificacion

// Función que Panel.js llama al abrir la sección
window.Usuarios_AlAbrir = function () {
    Usuarios_CargarDropdowns(function () {
        Usuarios_Listar();
    });
};

// -------------------- CARGAR DROPDOWNS --------------------
function Usuarios_CargarDropdowns(callback) {
    if (!ValidarSesion()) return;

    var pendientes = 5;
    var listo = function () { pendientes--; if (pendientes === 0 && callback) callback(); };

    // Roles
    $.ajax({
        type: "POST", url: "frmPanelAdmin.aspx/ListarRoles",
        data: JSON.stringify({ obj_Parametros_JS: [g_InstitucionId] }),
        contentType: "application/json; charset=utf-8", dataType: "json",
        success: function (r) {
            usr_roles = r.d || [];
            var ddl = $("#usr_ddlRol");
            ddl.find("option:gt(0)").remove();
            for (var i = 0; i < usr_roles.length; i++) {
                ddl.append('<option value="' + usr_roles[i].RolId + '">' + usr_roles[i].Rol + '</option>');
            }
            listo();
        },
        error: listo
    });

    // Tipos de identificacion
    $.ajax({
        type: "POST", url: "frmPanelAdmin.aspx/ListarTiposIdentificacion",
        data: JSON.stringify({ obj_Parametros_JS: [g_InstitucionId] }),
        contentType: "application/json; charset=utf-8", dataType: "json",
        success: function (r) {
            usr_tiposId = r.d || [];
            var ddl = $("#usr_ddlTipoId");
            ddl.find("option:gt(0)").remove();
            for (var i = 0; i < usr_tiposId.length; i++) {
                ddl.append('<option value="' + usr_tiposId[i].TipoIdentificacionId + '">' + usr_tiposId[i].TipoIdentificacion + '</option>');
            }
            listo();
        },
        error: listo
    });

    // Carreras (reutiliza el WebMethod existente de Carreras)
    $.ajax({
        type: "POST", url: "frmPanelAdmin.aspx/ListarCarreras",
        data: JSON.stringify({ obj_Parametros_JS: [g_InstitucionId] }),
        contentType: "application/json; charset=utf-8", dataType: "json",
        success: function (r) {
            var ddl = $("#usr_ddlCarrera");
            ddl.find("option:gt(0)").remove();
            var datos = r.d || [];
            for (var i = 0; i < datos.length; i++) {
                if (datos[i].Activa === "True")
                    ddl.append('<option value="' + datos[i].CarreraId + '">' + datos[i].Nombre + '</option>');
            }
            listo();
        },
        error: listo
    });

    // Departamentos (reutiliza el WebMethod existente de Departamentos)
    $.ajax({
        type: "POST", url: "frmPanelAdmin.aspx/ListarDepartamentos",
        data: JSON.stringify({ obj_Parametros_JS: [g_InstitucionId] }),
        contentType: "application/json; charset=utf-8", dataType: "json",
        success: function (r) {
            var ddl = $("#usr_ddlDepartamento");
            ddl.find("option:gt(0)").remove();
            var datos = r.d || [];
            for (var i = 0; i < datos.length; i++) {
                if (datos[i].Activo === "True")
                    ddl.append('<option value="' + datos[i].DepartamentoId + '">' + datos[i].Nombre + '</option>');
            }
            listo();
        },
        error: listo
    });

    // Equipos de soporte (reutiliza el WebMethod de Equipos)
    $.ajax({
        type: "POST", url: "frmPanelAdmin.aspx/ListarEquipos",
        data: JSON.stringify({ obj_Parametros_JS: [g_InstitucionId] }),
        contentType: "application/json; charset=utf-8", dataType: "json",
        success: function (r) {
            var ddl = $("#usr_ddlEquipo");
            ddl.find("option:gt(0)").remove();
            var datos = r.d || [];
            for (var i = 0; i < datos.length; i++) {
                ddl.append(new Option(datos[i].Equipo, datos[i].EquipoId));
            }
            listo();
        },
        error: listo
    });
}

// -------------------- LISTAR --------------------
function Usuarios_Listar() {
    if (!ValidarSesion()) return;

    var params = [g_InstitucionId];

    $.ajax({
        type: "POST", url: "frmPanelAdmin.aspx/ListarUsuarios",
        data: JSON.stringify({ obj_Parametros_JS: params }),
        contentType: "application/json; charset=utf-8", dataType: "json",
        success: function (r) { Usuarios_RenderTabla(r.d); },
        error: function () {
            $("#usr_tbodyUsuarios").html('<tr><td colspan="7" class="text-center">Error al cargar los usuarios.</td></tr>');
        }
    });
}

// -------------------- FILTRAR --------------------
function Usuarios_Filtrar() {
    if (!ValidarSesion()) return;

    var filtro = $.trim($("#usr_txtFiltro").val());
    if (filtro.length === 0) { Usuarios_Listar(); return; }

    var params = [g_InstitucionId, g_UsuarioId, filtro];

    $.ajax({
        type: "POST", url: "frmPanelAdmin.aspx/FiltrarUsuarios",
        data: JSON.stringify({ obj_Parametros_JS: params }),
        contentType: "application/json; charset=utf-8", dataType: "json",
        success: function (r) { Usuarios_RenderTabla(r.d); },
        error: function () {
            $("#usr_tbodyUsuarios").html('<tr><td colspan="7" class="text-center">Error al filtrar los usuarios.</td></tr>');
        }
    });
}

// -------------------- RENDER TABLA --------------------
function Usuarios_RenderTabla(datos) {
    var tbody = $("#usr_tbodyUsuarios");
    tbody.empty();

    if (!datos || datos.length === 0) {
        tbody.html('<tr><td colspan="7" class="text-center">No se encontraron usuarios.</td></tr>');
        return;
    }

    for (var i = 0; i < datos.length; i++) {
        var u = datos[i];

        var claseEstado = u.Activo === "True"? "badge badge--activo" : "badge badge--inactivo";
        var estadoTexto = u.Activo === "True" ? "Activo" : "Inactivo";
        var carreraDep = u.Carrera || u.Departamento || "-";
        if (u.Equipo) carreraDep += " / " + u.Equipo;

        var fila = '<tr>' +
            '<td>' + u.NombreCompleto + '</td>' +
            '<td>' + u.Correo + '</td>' +
            '<td>' + u.Rol + '</td>' +
            '<td>' + carreraDep + '</td>' +
            '<td>' + u.NumeroInterno + '</td>' +
            '<td><span class="' + claseEstado + '">' + estadoTexto + '</span></td>' +
            '<td class="admin-table__actions-col">' +
            '<button type="button" class="btn-icon btn-icon--edit" ' +
            'title="Editar" aria-label="Editar usuario" ' +
            'onclick="Usuarios_Editar(' + u.UsuarioId + ')">✏️</button> ' +
            (u.Activo === "True"
                ? '<button type="button" class="btn-icon btn-icon--delete btn-eliminar" ' +
                'title="Desactivar" aria-label="Desactivar usuario">🗑️</button>'
                : '<button type="button" class="btn-icon btn-icon--activar btn-activar" ' +
                'title="Activar" aria-label="Activar usuario">♻️</button>') +
            '</td>' +
            '</tr>';

        var filaUsuario = $(fila);
        filaUsuario.find(".btn-eliminar").on(
            "click",
            { usuarioId: u.UsuarioId, nombre: u.NombreCompleto },
            function (evento) {
                Usuarios_Eliminar(evento.data.usuarioId, evento.data.nombre);
            }
        );
        filaUsuario.find(".btn-activar").on(
            "click",
            { usuarioId: u.UsuarioId, nombre: u.NombreCompleto },
            function (evento) {
                Usuarios_Activar(evento.data.usuarioId, evento.data.nombre);
            }
        );

        tbody.append(filaUsuario);
    }
}

// -------------------- CAMBIO DE ROL (condicional) --------------------
function Usuarios_CambioRol() {
    var rolId = parseInt($("#usr_ddlRol").val()) || 0;

    var departamento = $("#usr_ddlDepartamento");
    departamento.prop("disabled", rolId === 4);

    if (rolId === 4) {
        var administracionGeneral = departamento.find("option").filter(function () {
            return this.text.trim().toLowerCase() === "administración general";
        });

        departamento.val(administracionGeneral.val() || "");
    }

    // Roles 1,2 = Estudiante, Profesor -> muestran Carrera
    // Roles 3,4 = Soporte tecnico, Administrativo -> muestran Departamento
    // Solo Rol 3 = Soporte tecnico -> muestra Equipo

    if (rolId === 1 || rolId === 2) {
        $("#usr_filaCarrera").show();
        $("#usr_filaDepartamento").hide();
        $("#usr_grupoEquipo").hide();
        $("#usr_ddlDepartamento").val("");
        $("#usr_ddlEquipo").val("");
    } else if (rolId === 3 || rolId === 4) {
        $("#usr_filaCarrera").hide();
        $("#usr_filaDepartamento").show();
        $("#usr_ddlCarrera").val("");
        if (rolId === 3) {
            $("#usr_grupoEquipo").show();
        } else {
            $("#usr_grupoEquipo").hide();
            $("#usr_ddlEquipo").val("");
        }
    } else {
        $("#usr_filaCarrera").hide();
        $("#usr_filaDepartamento").hide();
        $("#usr_grupoEquipo").hide();
    }

    // Cambiar label del numero interno segun TipoNumeroInterno del rol
    var rolSeleccionado = null;
    for (var i = 0; i < usr_roles.length; i++) {
        if (parseInt(usr_roles[i].RolId) === rolId) { rolSeleccionado = usr_roles[i]; break; }
    }
    if (rolSeleccionado) {
        var tipo = rolSeleccionado.TipoNumeroInterno || "Numero interno";
        $("#usr_lblNumeroInterno").html(tipo + ' <span class="requerido">*</span>');
    }
}

// -------------------- ABRIR MODAL NUEVO --------------------
function Usuarios_AbrirModalNuevo() {
    usr_esEdicion = false;
    $("#usr_modalTitulo").text("Nuevo Usuario");
    $("#usr_hdnUsuarioId").val("0");
    $("#usr_txtNombre").val("");
    $("#usr_txtApellidos").val("");
    $("#usr_ddlRol").val("");
    $("#usr_txtCorreo").val("");
    $("#usr_ddlTipoId").val("");
    $("#usr_txtIdentificacion").val("");
    $("#usr_txtNumeroInterno").val("");
    $("#usr_txtContrasena").val("");
    $("#usr_ddlCarrera").val("");
    $("#usr_ddlDepartamento").val("");
    $("#usr_ddlEquipo").val("");
    $("#usr_ddlEstado").val("true");
    $("#usr_filaCarrera").hide();
    $("#usr_filaDepartamento").hide();
    $("#usr_grupoEquipo").hide();
    $("#usr_filaEstado").hide();
    $("#usr_grupoContrasena").show();
    $("#usr_lblContrasena").html('Contrase&#241;a <span class="requerido">*</span>');
    $("#usr_ddlRol, #usr_ddlEstado").prop("disabled", false);
    $("#usr_avisoCuentaPropia").prop("hidden", true);
    $("#usr_modal").css("display", "flex");
}
// -------------------- EDITAR --------------------
function Usuarios_Editar(usuarioId) {
    if (!ValidarSesion()) return;

    var params = [g_InstitucionId, g_UsuarioId, usuarioId.toString()];

    $.ajax({
        type: "POST", url: "frmPanelAdmin.aspx/InfoUsuario",
        data: JSON.stringify({ obj_Parametros_JS: params }),
        contentType: "application/json; charset=utf-8", dataType: "json",
        success: function (r) {
            if (r.d && r.d.length > 0) {
                var u = r.d[0];
                usr_esEdicion = true;
                $("#usr_modalTitulo").text("Editar Usuario");
                $("#usr_hdnUsuarioId").val(u.UsuarioId);
                $("#usr_txtNombre").val(u.Nombre);
                $("#usr_txtApellidos").val(u.Apellidos);
                $("#usr_ddlRol").val(u.RolId);
                $("#usr_txtCorreo").val(u.Correo);
                $("#usr_ddlTipoId").val(u.TipoIdentificacionId);
                $("#usr_txtIdentificacion").val(u.Identificacion);
                $("#usr_txtNumeroInterno").val(u.NumeroInterno);
                $("#usr_txtContrasena").val("");
                $("#usr_ddlCarrera").val(u.CarreraId || "");
                $("#usr_ddlDepartamento").val(u.DepartamentoId || "");
                $("#usr_ddlEquipo").val(u.EquipoId || "");
                $("#usr_ddlEstado").val(u.Activo.toLowerCase());
                $("#usr_filaEstado").show();
                var esCuentaPropia = String(usuarioId) === String(g_UsuarioId);

                $("#usr_ddlRol, #usr_ddlEstado").prop("disabled", esCuentaPropia);
                $("#usr_avisoCuentaPropia").prop("hidden", !esCuentaPropia);
                $("#usr_grupoContrasena").show();
                $("#usr_lblContrasena").html('Contrase&#241;a <small>(dejar vac&#237;o para no cambiar)</small>');
                Usuarios_CambioRol();
                $("#usr_modal").css("display", "flex");
            } else {
                Swal.fire("Error", "No se pudo obtener la información del usuario.", "error");
            }
        },
        error: function () {
            Swal.fire("Error", "Error al obtener la informacion del usuario.", "error");
        }
    });
}

// -------------------- GUARDAR --------------------
function Usuarios_Guardar() {
    if (!ValidarSesion()) return;

    var nombre = $.trim($("#usr_txtNombre").val());
    var apellidos = $.trim($("#usr_txtApellidos").val());
    var rolId = $("#usr_ddlRol").val();
    var correo = $.trim($("#usr_txtCorreo").val());
    var tipoIdId = $("#usr_ddlTipoId").val();
    var identificacion = $.trim($("#usr_txtIdentificacion").val());
    var numeroInterno = $.trim($("#usr_txtNumeroInterno").val());
    var contrasena = $("#usr_txtContrasena").val();

    if (!nombre || !apellidos || !rolId || !correo || !tipoIdId || !identificacion || !numeroInterno) {
        Swal.fire("Atención", "Completa todos los campos obligatorios.", "warning");
        return;
    }
    if (!usr_esEdicion && !contrasena) {
        Swal.fire("Atención", "La contrasena es obligatoria para usuarios nuevos.", "warning");
        return;
    }

    var rolNum = parseInt(rolId);
    var carreraId = "";
    var departamentoId = "";
    var equipoId = "";

    if (rolNum === 1 || rolNum === 2) {
        carreraId = $("#usr_ddlCarrera").val();
        if (!carreraId) { Swal.fire("Atención", "Selecciona una carrera.", "warning"); return; }
    } else if (rolNum === 3 || rolNum === 4) {
        departamentoId = $("#usr_ddlDepartamento").val();
        if (!departamentoId) {
            var mensaje = rolNum === 4
                ? "Comprueba que Administración General esté activo en el catálogo de departamentos."
                : "Selecciona un departamento.";

            Swal.fire("Atención", mensaje, "warning");
            return;
        }
        if (rolNum === 3) equipoId = $("#usr_ddlEquipo").val() || "";
    }

    var params;
    var metodo;

    if (usr_esEdicion) {
        var usuarioId = $("#usr_hdnUsuarioId").val();
        var activo = $("#usr_ddlEstado").val();
        // [0]=Inst, [1]=UsrGlobal, [2]=UsrId, [3]=Rol, [4]=Carrera, [5]=Depto, [6]=Equipo,
        // [7]=TipoId, [8]=Identificacion, [9]=NumInterno, [10]=Nombre, [11]=Apellidos, [12]=Correo, [13]=Contra, [14]=Activo
        params = [g_InstitucionId, g_UsuarioId, usuarioId, rolId, carreraId, departamentoId, equipoId,
                  tipoIdId, identificacion, numeroInterno, nombre, apellidos, correo, contrasena, activo];
        metodo = "ActualizarUsuario";
    } else {
        // [0]=Inst, [1]=UsrGlobal, [2]=Rol, [3]=Carrera, [4]=Depto, [5]=Equipo,
        // [6]=TipoId, [7]=Identificacion, [8]=NumInterno, [9]=Nombre, [10]=Apellidos, [11]=Correo, [12]=Contra
        params = [g_InstitucionId, g_UsuarioId, rolId, carreraId, departamentoId, equipoId,
                  tipoIdId, identificacion, numeroInterno, nombre, apellidos, correo, contrasena];
        metodo = "InsertarUsuario";
    }

    $.ajax({
        type: "POST", url: "frmPanelAdmin.aspx/" + metodo,
        data: JSON.stringify({ obj_Parametros_JS: params }),
        contentType: "application/json; charset=utf-8", dataType: "json",
        success: function (r) {
            var partes = r.d.split("<SPLITER>");
            var codigo = partes[0];
            var mensaje = partes[1];

            if (parseInt(codigo) > 0) {
                Swal.fire("Éxito", mensaje, "success");
                Usuarios_CerrarModal();
                Usuarios_Listar();
            } else {
                Swal.fire("Error", mensaje, "error");
            }
        },
        error: function () {
            Swal.fire("Error", "Ocurrió un error inesperado. Intenta de nuevo.", "error");
        }
    });
}

// -------------------- ELIMINAR (DESACTIVAR) --------------------
function Usuarios_Eliminar(usuarioId, nombre) {
    if (!ValidarSesion()) return;

    Swal.fire({
        title: "Desactivar usuario",
        text: "¿Estás seguro de desactivar al usuario \"" + nombre + "\"?",
        icon: "warning",
        showCancelButton: true,
        confirmButtonColor: "#d33",
        confirmButtonText: "Sí, desactivar",
        cancelButtonText: "Cancelar"
    }).then(function (result) {
        if (result.isConfirmed) {
            var params = [g_InstitucionId, g_UsuarioId, usuarioId.toString()];

            $.ajax({
                type: "POST", url: "frmPanelAdmin.aspx/EliminarUsuario",
                data: JSON.stringify({ obj_Parametros_JS: params }),
                contentType: "application/json; charset=utf-8", dataType: "json",
                success: function (r) {
                    var partes = r.d.split("<SPLITER>");
                    var codigo = partes[0];
                    var mensaje = partes[1];

                    if (parseInt(codigo) > 0) {
                        Swal.fire("Desactivado", mensaje, "success");
                        Usuarios_Listar();
                    } else {
                        Swal.fire("Error", mensaje, "error");
                    }
                },
                error: function () {
                    Swal.fire("Error", "Ocurrió un error inesperado. Intenta de nuevo.", "error");
                }
            });
        }
    });
}

function Usuarios_Activar(usuarioId, nombre) {
    if (!ValidarSesion()) return;

    Swal.fire({
        title: "Activar usuario",
        text: "¿Quieres reactivar la cuenta de " + nombre + "?",
        icon: "question",
        showCancelButton: true,
        confirmButtonText: "Sí, activar",
        cancelButtonText: "Cancelar"
    }).then(function (resultado) {
        if (!resultado.isConfirmed) return;

        var consulta = [
            g_InstitucionId,
            g_UsuarioId,
            usuarioId.toString()
        ];

        $.ajax({
            type: "POST",
            url: "frmPanelAdmin.aspx/InfoUsuario",
            data: JSON.stringify({ obj_Parametros_JS: consulta }),
            contentType: "application/json; charset=utf-8",
            dataType: "json"
        }).then(function (respuesta) {
            var usuario = respuesta.d && respuesta.d[0];

            if (!usuario) {
                Swal.fire("Error", "No se pudieron cargar los datos del usuario.", "error");
                return;
            }

            if (String(usuario.Activo).toLowerCase() === "true") {
                Usuarios_Listar();
                Swal.fire("Usuario activo", "La cuenta ya está activa.", "info");
                return;
            }

            // Mismo orden que recibe el WebMethod ActualizarUsuario.
            var parametros = [
                g_InstitucionId,            // [0] Institución
                g_UsuarioId,                // [1] Administrador que realiza la acción
                usuario.UsuarioId,          // [2] Cuenta seleccionada
                usuario.RolId,              // [3]
                usuario.CarreraId,          // [4]
                usuario.DepartamentoId,     // [5]
                usuario.EquipoId,           // [6]
                usuario.TipoIdentificacionId, // [7]
                usuario.Identificacion,     // [8]
                usuario.NumeroInterno,      // [9]
                usuario.Nombre,             // [10]
                usuario.Apellidos,          // [11]
                usuario.Correo,             // [12]
                "",                         // [13] Conservar la contraseña
                "true"                      // [14] Reactivar la cuenta
            ];

            return $.ajax({
                type: "POST",
                url: "frmPanelAdmin.aspx/ActualizarUsuario",
                data: JSON.stringify({ obj_Parametros_JS: parametros }),
                contentType: "application/json; charset=utf-8",
                dataType: "json"
            }).then(function (respuestaActualizacion) {
                var partes = respuestaActualizacion.d.split("<SPLITER>");

                if (Number(partes[0]) > 0) {
                    Usuarios_Listar();
                    Swal.fire("Usuario activado", "La cuenta se reactivó correctamente.", "success");
                } else {
                    Swal.fire("Error", partes[1] || "No se pudo reactivar la cuenta.", "error");
                }
            });
        }).fail(function () {
            Swal.fire("Error", "No se pudo completar la solicitud de reactivación.", "error");
        });
    });
}

// -------------------- CERRAR MODAL --------------------

function Usuarios_CerrarModal() {
    $("#usr_modal").hide();
}
