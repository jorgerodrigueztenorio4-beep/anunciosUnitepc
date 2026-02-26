//using System;
//using System.Collections.Generic;
//using System.Data;
//using System.Linq;
//using System.Web;
//using System.Web.Script.Serialization;
//using System.Web.UI;
//using System.Web.UI.WebControls;

//public partial class AnunciosUnitepc : System.Web.UI.Page
//{

//    protected void Page_Load(object sender, EventArgs e)
//    {
//        if (!IsPostBack)
//        {
//                 CargarHoraInicioClases();
//        }
//    }
//    private void CargarHoraInicioClases()
//    {

//    }

//    protected void RecorridoGridView()
//    {
//        List<string> mensajes = new List<string>();

//        foreach (GridViewRow row in Gv_horaInicioClases.Rows)
//        {
//            mensajes.Add(row.Cells[6].Text);
//        }

//        // Serializar la lista de mensajes a JSON
//        string jsonMensajes = new JavaScriptSerializer().Serialize(mensajes);

//        // Llamar a una función JavaScript que procese los mensajes uno por uno
//        string script = string.Format("ProcesarMensajes({0});", jsonMensajes);
//        ScriptManager.RegisterStartupScript(this, GetType(), "ProcesarMensajes", script, true);
//        mensajes.Clear();
//    }


//    protected void gv_horario_RowDataBound(object sender, GridViewRowEventArgs e)
//    {


//    }



//}

using System;
using System.Collections.Generic;
using System.Web.Script.Serialization;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class AnunciosUnitepc : System.Web.UI.Page
{
    private int clasesEnCurso = 0;
    private int clasesPorIniciar = 0;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            // Fuerza carga del GridView
            gv_horario.DataBind();
        }
    }

    protected void gv_horario_RowDataBound(object sender, GridViewRowEventArgs e)
    {

        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            string obs = DataBinder.Eval(e.Row.DataItem, "Observaciones").ToString();
            if (obs == "Clase en Curso")
                e.Row.CssClass = "row-en-curso";
            else
                e.Row.CssClass = "row-por-cursar";
        }
    }

    protected override void Render(HtmlTextWriter writer)
    {
        base.Render(writer);

        // Después de renderizar todo el GridView
        ActualizarContadoresFront();
    }

    private void ActualizarContadoresFront()
    {
        // 1. Actualizamos los textos de los contadores
        // 2. IMPORTANTE: Llamamos a 'initMarquee()' para que la animación no se detenga
        string script = string.Format(@"
        document.getElementById('clasesCurso').innerText = '{0}';
        document.getElementById('clasesPendientes').innerText = '{1}';
        if(typeof initMarquee === 'function') {{ initMarquee(); }}",
            clasesEnCurso, clasesPorIniciar);

        ScriptManager.RegisterStartupScript(this, GetType(), "ActualizarContadores", script, true);
    }

    // ================================
    // 🔊 MENSAJES POR VOZ AUTOMÁTICOS
    // ================================
    protected void RecorridoGridView()
    {
        List<string> mensajes = new List<string>();

        foreach (GridViewRow row in gv_horario.Rows)
        {
            if (row.RowType == DataControlRowType.DataRow)
            {
                string estado = row.Cells[8].Text; // Columna Estado
                string docente = row.Cells[2].Text;
                string materia = row.Cells[5].Text;
                string aula = row.Cells[4].Text;

                if (estado == "Clases por Cursar")
                {
                    mensajes.Add("La clase de " + materia +
             " con el docente " + docente +
             " en el aula " + aula +
             " está por comenzar.");
                }
            }
        }

        if (mensajes.Count > 0)
        {
            string jsonMensajes = new JavaScriptSerializer().Serialize(mensajes);
            string script = string.Format("ProcesarMensajes({0});", jsonMensajes);
            ScriptManager.RegisterStartupScript(this, GetType(), "ProcesarMensajes", script, true);
        }
    }
}