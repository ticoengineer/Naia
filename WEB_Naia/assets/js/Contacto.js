function EnviarCorreoContacto() {
    var obj_Parametros_JS = new Array();
    obj_Parametros_JS[0] = $("#txtNombre").val().trim();         // Nombre
    obj_Parametros_JS[1] = $("#txtCorreo").val().trim();         // Correo
    obj_Parametros_JS[2] = $("#txtUniversidad").val().trim();    // Universidad (opcional)
    obj_Parametros_JS[3] = $("#cboAsunto").val();                // Asunto
    obj_Parametros_JS[4] = $("#txtMensaje").val().trim();        // Mensaje

    // Se convierte a JSON para enviarlo al WebMethod
    var parametros = JSON.stringify({ "obj_Parametros_JS": obj_Parametros_JS });

    // Evita doble clic mientras se envía
    var boton = $("#btnEnviarContacto");
    boton.prop("disabled", true).text("Enviando...");

    jQuery.ajax({
        type: "POST",
        url: "contact.aspx/EnviarCorreoContacto",   // página/WebMethod
        data: parametros,
        contentType: "application/json; charset=utf-8",
        dataType: "json",
        cache: false,
        success: function (msg) {
            var res = msg.d;

            if (res === undefined) {
                Swal.fire({ icon: 'error', title: 'Error en la conexión', text: 'No se pudo comunicar con el servidor.' });
                return;
            }

            // [0] Código · [1] Mensaje
            var arreglo = res.split("<SPLITER>");
            var resultado = arreglo[0];

            if (resultado === "1") {
                Swal.fire({
                    position: 'center',
                    icon: 'success',
                    title: 'Solicitud de contacto',
                    text: arreglo[1],
                    showConfirmButton: false,
                    timer: 4500,
                    timerProgressBar: true
                });
                $("#frmContacto")[0].reset();   // limpia el formulario
            }
            else {
                Swal.fire({ icon: 'error', title: 'Solicitud de contacto', text: arreglo[1] });
            }
        },
        error: function () {
            Swal.fire({ icon: 'error', title: 'Error en la conexión', text: 'No se pudo comunicar con el servidor.' });
        },
        complete: function () {
            boton.prop("disabled", false).text("Enviar mensaje");
        }
    });
}
