using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.IO;

public partial class LoginSistem : System.Web.UI.Page
{
    DataTable ds_loguin = new DataTable();
    protected void Page_Load(object sender, EventArgs e)
    {
        this.Txbx_username.Focus();
        GridView_usuarios.DataBind();
    }

    protected void Btn_ingresar_Click(object sender, EventArgs e)
    {
        int numero = 0;
        int rol = 0;
        int id_usuario = 0;
        GridView_usuarios.DataBind();
        if (GridView_usuarios.Rows.Count == 1)
        {
            Session["numero_ci"] = GridView_usuarios.Rows[0].Cells[1].Text;
            Session["rol_usuario"] = GridView_usuarios.Rows[0].Cells[3].Text;
            Session["id_usuario"] = GridView_usuarios.Rows[0].Cells[0].Text;
            rol = Convert.ToInt16(GridView_usuarios.Rows[0].Cells[3].Text);
            
            //Label_usuario.Text = Session["nombre_usuario"].ToString();
            Label_id_usuario.Text = Session["id_usuario"].ToString();
            Gv_personalUsuario.DataBind();
            if(Gv_personalUsuario.Rows.Count == 1){
                Session["nombre_usuario"] = Gv_personalUsuario.Rows[0].Cells[1].Text + " " + Gv_personalUsuario.Rows[0].Cells[2].Text;
            }
            switch (rol)
            {
                case 1:
                    Response.Redirect("ADM_inicio.aspx");
                    break;
                case 2:
                    Response.Redirect("GD_inicio.aspx");
                    break;
                case 3:
                    Response.Redirect("CJ_AtencionClientesV2.aspx");
                    break;
                case 5:
                    Response.Redirect("TR_AtencionClientesV2.aspx");
                    break;
                case 6:
                    Response.Redirect("inicioDAF.aspx");
                    break;
            }
        }
        else
        {
            Response.Redirect("LoginSistem.aspx");
        }
    }
}