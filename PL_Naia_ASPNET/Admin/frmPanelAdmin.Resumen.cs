using System;
using System.Collections.Generic;
using System.Web.Services;
using DAL_Naia_ASPNET.Entidades;
using BLL_Naia_ASPNET.Entidades;

namespace PL_Naia_ASPNET.Admin
{
    public partial class frmPanelAdmin : System.Web.UI.Page
    {
        // ==================== DASHBOARD TICKETS ====================
        [WebMethod]
        public static object DashboardTickets(List<string> obj_Parametros_JS)
        {
            try
            {
                cls_Tickets_DAL obj_DAL = new cls_Tickets_DAL();
                cls_Tickets_BLL obj_BLL = new cls_Tickets_BLL();

                obj_DAL.iInstitucionId = Convert.ToInt32(obj_Parametros_JS[0]);
                obj_DAL.iIdUsuarioGlobal = Convert.ToInt32(obj_Parametros_JS[1]);

                obj_BLL.Dashboard_Tickets(ref obj_DAL);

                if (!string.IsNullOrEmpty(obj_DAL.sMSJError))
                    return new List<Dictionary<string, string>>();

                List<Dictionary<string, string>> lista = new List<Dictionary<string, string>>();
                foreach (System.Data.DataRow fila in obj_DAL.dtDatos.Rows)
                {
                    Dictionary<string, string> item = new Dictionary<string, string>();
                    foreach (System.Data.DataColumn col in obj_DAL.dtDatos.Columns)
                        item[col.ColumnName] = fila[col].ToString();
                    lista.Add(item);
                }
                return lista;
            }
            catch
            {
                return new List<Dictionary<string, string>>();
            }
        }
    }
}
