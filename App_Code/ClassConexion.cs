using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Data.SqlClient;

/// <summary>
/// Summary description for ClassConexion
/// </summary>
public class ClassConexion
{
    public String cadena = "Data Source=.;Initial Catalog=sis_atencion_cliente;Integrated Security=True";
    private SqlConnection conectar = new SqlConnection();
    


    public SqlConnection conectardb = new SqlConnection();
    public ClassConexion()
    {
        //
        // TODO: Add constructor logic     
            conectardb.ConnectionString = cadena;
    }
    public void openCon()
    {
        try
        {
            conectardb.Open();
        }
        catch (Exception ex)
        {
            Console.WriteLine("error al abrir la base de datos");
        }
    }

    public void CloseCon()
    {
        conectardb.Close();
    }

    
}