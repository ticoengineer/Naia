using BLL_Naia_ASPNET.BD;
using DAL_Naia_ASPNET.BD;
using DAL_Naia_ASPNET.WEB;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace BLL_Naia_ASPNET.WEB
{
    public class cls_WEB_BLL
    {
        /// <summary>
        /// SP_ENVIA_CORREO_CONTACTO · Envía a naiainc.cr@gmail.com lo que escribieron en el formulario de contacto.
        /// sValorScalar: 1 enviado · -4 faltan datos · -7 correo inválido · 0 error
        /// </summary>
        public void Envio_Correo_Contacto(ref cls_WEB_DAL obj_WEB_DAL)
        {
            try
            {
                /*Objetos para comunicación al ámbito de BD*/
                cls_BD_DAL obj_BD_DAL = new cls_BD_DAL();
                cls_BD_BLL obj_BD_BLL = new cls_BD_BLL();

                /*Dar forma al Data Table de parámetros del objeto de la entidad*/
                obj_WEB_DAL.dtParametros = null;
                obj_WEB_DAL.dtParametros = obj_BD_BLL.ObtieneDTParametros(obj_WEB_DAL.dtParametros);

                /*Parámetros del SP · Regla: Nombre, Código de Tipo de Dato, Valor  (7 = NVarChar, por las tildes)*/
                obj_WEB_DAL.dtParametros.Rows.Add("@Nombre", "7", obj_WEB_DAL.sNombre);
                obj_WEB_DAL.dtParametros.Rows.Add("@Correo", "7", obj_WEB_DAL.sCorreo);
                obj_WEB_DAL.dtParametros.Rows.Add("@Universidad", "7", obj_WEB_DAL.sUniversidad);
                obj_WEB_DAL.dtParametros.Rows.Add("@Asunto", "7", obj_WEB_DAL.sAsunto);
                obj_WEB_DAL.dtParametros.Rows.Add("@Mensaje", "7", obj_WEB_DAL.sMensaje);

                /*Nombre del SP desde la llave del Web.config · SCALAR porque el SP devuelve un solo valor*/
                obj_BD_DAL.sNomSP = ConfigurationManager.AppSettings["SP_ENVIA_CORREO_CONTACTO"];
                obj_BD_DAL.sIndAxn = "SCALAR";
                obj_BD_DAL.DT_Parametros = obj_WEB_DAL.dtParametros;

                /*Ejecutar en base de datos*/
                obj_BD_BLL.EjecutaProcesosComando(ref obj_BD_DAL);

                /*Si el mensaje de error viene vacío, todo se ejecutó bien y recuperamos la respuesta del SP*/
                obj_WEB_DAL.sMSJError = obj_BD_DAL.sMsjErrorBD;
                obj_WEB_DAL.sValorScalar = (obj_BD_DAL.sMsjErrorBD == string.Empty) ? obj_BD_DAL.sValorScalar : null;
            }
            catch (Exception ex) { throw ex; }
        }
    }
}
