using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;

public partial class PantallaAnunciosV2 : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }

    protected void Btn_actuliza_Click(object sender, EventArgs e)
    {
        try
        {
            //Lbl_mensaje.Text = "Cargando datos...";
            //Lbl_mensaje.Visible = true;



            //ServiceReference3.WEB_SERVICE_SEGUIMIENTOSoapClient servHorario = new ServiceReference3.WEB_SERVICE_SEGUIMIENTOSoapClient();
            //GridViewHorarios.DataSource = servHorario.horarios_florida();
            //GridViewHorarios.DataBind();






            //servHorario.Close();

            //DataSet datasetFron = new DataSet();

            //using (ServiceReference3.WEB_SERVICE_SEGUIMIENTOSoapClient servicioHorarios = new ServiceReference3.WEB_SERVICE_SEGUIMIENTOSoapClient())
            //{
            //    datasetFron = (DataSet)Convert.ChangeType(servicioHorarios.horarios_florida(), typeof(DataSet));

            //}

            //if (datasetFron != null && datasetFron.Tables.Count > 0 && datasetFron.Tables[0].Rows.Count > 0)
            //{
            //    GridViewHorarios.DataSource = datasetFron;
            //    GridViewHorarios.DataBind();
            //    GridViewHorarios.Visible = true;
            //}
            //else
            //{
            //    Lbl_mensaje.Text = "No se encontraron datos.";
            //    GridViewHorarios.Visible = false;
            //}
        }
        catch (Exception ex)
        {
            Lbl_mensaje.Text = "Error: " + ex.Message;
            GridViewHorarios.Visible = false;
        }
    }
}