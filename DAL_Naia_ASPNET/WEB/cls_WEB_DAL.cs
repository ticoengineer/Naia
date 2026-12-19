using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace DAL_Naia_ASPNET.WEB
{
    /// <summary>
    /// Entidad del sitio web (WEB_Naia).
    /// Guarda lo que la persona escribe en el formulario de contacto (contact.aspx).
    /// </summary>
    public class cls_WEB_DAL
    {
        #region Variables Privadas
        /*Sección de campos del formulario de contacto*/
        private string _sNombre, _sCorreo, _sUniversidad, _sAsunto, _sMensaje;

        /*Sección presente en todas las clases*/
        private string _sValorScalar, _sAXN, _sMSJError;
        private DataTable _dtDatos, _dtParametros;
        #endregion

        #region Variables Públicas o Constructores
        public string sNombre { get => _sNombre; set => _sNombre = value; }
        public string sCorreo { get => _sCorreo; set => _sCorreo = value; }
        public string sUniversidad { get => _sUniversidad; set => _sUniversidad = value; }
        public string sAsunto { get => _sAsunto; set => _sAsunto = value; }
        public string sMensaje { get => _sMensaje; set => _sMensaje = value; }

        public string sValorScalar { get => _sValorScalar; set => _sValorScalar = value; }
        public string sAXN { get => _sAXN; set => _sAXN = value; }
        public string sMSJError { get => _sMSJError; set => _sMSJError = value; }
        public DataTable dtDatos { get => _dtDatos; set => _dtDatos = value; }
        public DataTable dtParametros { get => _dtParametros; set => _dtParametros = value; }
        #endregion
    }
}
