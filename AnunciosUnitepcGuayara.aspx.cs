using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.Script.Serialization;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class AnunciosUnitepcGuayara : System.Web.UI.Page
{

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
                 CargarHoraInicioClases();
        }
    }
    private void CargarHoraInicioClases()
    {
      
    }

    protected void RecorridoGridView()
    {
        List<string> mensajes = new List<string>();

        foreach (GridViewRow row in Gv_horaInicioClases.Rows)
        {
            mensajes.Add(row.Cells[6].Text);
        }

        // Serializar la lista de mensajes a JSON
        string jsonMensajes = new JavaScriptSerializer().Serialize(mensajes);

        // Llamar a una función JavaScript que procese los mensajes uno por uno
        string script = string.Format("ProcesarMensajes({0});", jsonMensajes);
        ScriptManager.RegisterStartupScript(this, GetType(), "ProcesarMensajes", script, true);
        mensajes.Clear();
    }
   

    protected void gv_horario_RowDataBound(object sender, GridViewRowEventArgs e)
    {
        //HABILITAr en caso de querer mostrar solo una carrera
        //if (e.Row.RowType == DataControlRowType.DataRow)
        //{
        //    // Buscar la columna llamada "Carrera"
        //    int indexCarrera = -1;

        //    // Obtener índice de la columna "Carrera" solo una vez
        //    if (indexCarrera == -1)
        //    {
        //        for (int i = 0; i < gv_horario.HeaderRow.Cells.Count; i++)
        //        {
        //            if (gv_horario.HeaderRow.Cells[i].Text.Trim().ToLower() == "carrera")
        //            {
        //                indexCarrera = i;
        //                break;
        //            }
        //        }
        //    }

        //    if (indexCarrera >= 0)
        //    {
        //        string valorCarrera = e.Row.Cells[indexCarrera].Text.Trim().ToLower();

        //        if (!valorCarrera.Contains("medicina"))
        //        {
        //            e.Row.Visible = false;
        //        }
        //    }
        //}
    }



}