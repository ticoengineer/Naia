using BLL_Naia_ASPNET.WEB;
using DAL_Naia_ASPNET.WEB;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WEB_Naia
{
    public partial class contact : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        /// <summary>
        /// Lo llama Contacto.js por AJAX cuando se envía el formulario de contacto.
        /// Recibe (en este orden): [0] Nombre · [1] Correo · [2] Universidad · [3] Asunto · [4] Mensaje
        /// Respuesta: "código<SPLITER>mensaje"  ·  1 enviado · -4 faltan datos · -7 correo inválido · 0 error
        /// </summary>
        [WebMethod]
        public static string EnviarCorreoContacto(List<string> obj_Parametros_JS)
        {
            try
            {
                string _mensaje = string.Empty;

                /*Objetos de la entidad con la que estamos trabajando*/
                cls_WEB_DAL obj_WEB_DAL = new cls_WEB_DAL();
                cls_WEB_BLL obj_WEB_BLL = new cls_WEB_BLL();

                /*Descomponer los valores que envía el JS y asignarlos a los atributos de nuestro objeto*/
                obj_WEB_DAL.sNombre = obj_Parametros_JS[0].ToString();
                obj_WEB_DAL.sCorreo = obj_Parametros_JS[1].ToString();
                obj_WEB_DAL.sUniversidad = obj_Parametros_JS[2].ToString();
                obj_WEB_DAL.sAsunto = obj_Parametros_JS[3].ToString();
                obj_WEB_DAL.sMensaje = obj_Parametros_JS[4].ToString();

                /*Ejecutar la lógica de negocio*/
                obj_WEB_BLL.Envio_Correo_Contacto(ref obj_WEB_DAL);

                /*Recuperar y evaluar la respuesta del SP*/
                if (obj_WEB_DAL.sValorScalar == "1")
                {
                    _mensaje = "1" + "<SPLITER>" + "¡Gracias por escribirnos! Nuestro equipo te contactará muy pronto.";
                }
                else if (obj_WEB_DAL.sValorScalar == "-4")
                {
                    _mensaje = "-4" + "<SPLITER>" + "Completa todos los campos obligatorios.";
                }
                else if (obj_WEB_DAL.sValorScalar == "-7")
                {
                    _mensaje = "-7" + "<SPLITER>" + "El correo que escribiste no es válido. Revísalo.";
                }
                else
                {
                    /*"0" o error de base de datos (sValorScalar = null)*/
                    _mensaje = "0" + "<SPLITER>" + "No se pudo completar el envío del mensaje. Intenta de nuevo más tarde.";
                }

                return _mensaje;
            }
            catch (Exception ex)
            {
                throw ex;
            }
        }
    }
}
