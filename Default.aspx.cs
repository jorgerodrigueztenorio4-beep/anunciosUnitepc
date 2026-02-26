using System;
using System.Collections.Generic;
using System.Linq;
using System.Net.Http;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Newtonsoft.Json;
using Newtonsoft.Json.Converters;
using System.Text;

public partial class _Default : System.Web.UI.Page
{

    protected void Page_Load(object sender, EventArgs e)
    {
        // No more boilerplate needed with top level statements (https://docs.microsoft.com/en-us/dotnet/core/tutorials/top-level-templates)
        

    }

    protected async void Button1_Click(object sender, EventArgs e)
    {
        //var client = new HttpClient();
        //var request = new HttpRequestMessage(HttpMethod.Post, "http://localhost:5000/api/EnableVisitor");

        //var content = new StringContent("{\r\n    \"cardNumber\": \"" + TxBx_cardNumber.Text +"\",\r\n    \"identityNumber\": \""+ TxBx_identityNumber.Text +"\",\r\n    \"fullname\": \"" + TxBx_fullname.Text + "\",\r\n     \"phoneNumber\": \""+ TxBx_phoneNumber.Text +"\"\r\n}", null, "application/json");
        //request.Content = content;
        //var response = await client.SendAsync(request);// await client.SendAsync(request);
        //response.EnsureSuccessStatusCode();
        //Console.WriteLine(await response.Content.ReadAsStringAsync());
        //Label1.Text = response.ToString();
        //Label2.Text = response.EnsureSuccessStatusCode().ToString();
        ////if (response.IsSuccessStatusCode()){
        ////    Label2.Text = "CONSULTA SATISFACTORIA";
        ////}
        ////Label2.text = Convert.ToString(await response.Content.ReadAsStringAsync());
        ////ScriptManager.RegisterStartupScript(this, this.GetType(), "console.log('')", javasScript, true);
        //if (response.IsSuccessStatusCode){
        //    Label1.Text = "LA CONSULTA FUE EXITOSA";
        //}

    }

    
}