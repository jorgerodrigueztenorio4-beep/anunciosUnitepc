<%@ Page Language="C#" AutoEventWireup="true" CodeFile="LoginSistem.aspx.cs" Inherits="LoginSistem" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title>UNITEPC</title>
    <link href="imagenes/log_un.ico" rel="icon"/>
    <link href="Styles/Bootstrap/css/bootstrap.min.css" rel="stylesheet" />
    <link href="Styles/stylelogin.css" rel="stylesheet" />
        
</head>
<body>
  <link href='http://fonts.googleapis.com/css?family=Source+Sans+Pro' rel='stylesheet' type='text/css' />
    
    <div class="login-form">
        <div class="head">
            <img src="imagenes/unitepc.png" alt="" />
        
        </div>
        <form id="form" runat="server">        
        <br />
        <br />
        <br />
        <br />
        <br />
        <br />
        <br />
        <br />
        <br />
        <br />
            <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:sis_atencion_clienteConnectionString %>" DeleteCommand="DELETE FROM [usuarios] WHERE [id_usuario] = @id_usuario" InsertCommand="INSERT INTO [usuarios] ([nombre_usuario], [password], [rol_usuario], [estado_usuario], [fecha_creacion], [fecha_update]) VALUES (@nombre_usuario, @password, @rol_usuario, @estado_usuario, @fecha_creacion, @fecha_update)" SelectCommand="SELECT * FROM [usuarios] WHERE (([nombre_usuario] = @nombre_usuario) AND ([password] = @password))" UpdateCommand="UPDATE [usuarios] SET [nombre_usuario] = @nombre_usuario, [password] = @password, [rol_usuario] = @rol_usuario, [estado_usuario] = @estado_usuario, [fecha_creacion] = @fecha_creacion, [fecha_update] = @fecha_update WHERE [id_usuario] = @id_usuario">
                <DeleteParameters>
                    <asp:Parameter Name="id_usuario" Type="Int32" />
                </DeleteParameters>
                <InsertParameters>
                    <asp:Parameter Name="nombre_usuario" Type="String" />
                    <asp:Parameter Name="password" Type="String" />
                    <asp:Parameter Name="rol_usuario" Type="Int32" />
                    <asp:Parameter Name="estado_usuario" Type="Int32" />
                    <asp:Parameter Name="fecha_creacion" Type="DateTime" />
                    <asp:Parameter Name="fecha_update" Type="DateTime" />
                </InsertParameters>
                <SelectParameters>
                    <asp:ControlParameter ControlID="Txbx_username" Name="nombre_usuario" PropertyName="Text" Type="String" />
                    <asp:ControlParameter ControlID="Txbx_password" Name="password" PropertyName="Text" Type="String" />
                </SelectParameters>
                <UpdateParameters>
                    <asp:Parameter Name="nombre_usuario" Type="String" />
                    <asp:Parameter Name="password" Type="String" />
                    <asp:Parameter Name="rol_usuario" Type="Int32" />
                    <asp:Parameter Name="estado_usuario" Type="Int32" />
                    <asp:Parameter Name="fecha_creacion" Type="DateTime" />
                    <asp:Parameter Name="fecha_update" Type="DateTime" />
                    <asp:Parameter Name="id_usuario" Type="Int32" />
                </UpdateParameters>
            </asp:SqlDataSource>
        <br />
        <ul>
            <li>
                <asp:Label ID="Label1" runat="server" Text="USUARIO" CssClass="font-weight-light"></asp:Label>
                <asp:TextBox ID="Txbx_username" runat="server"></asp:TextBox>

            </li>
            <li>
                <asp:Label ID="Label2" runat="server" Text="PASSWORD" CssClass="font-weight-light"></asp:Label>
                <asp:TextBox ID="Txbx_password" runat="server" TextMode="Password"></asp:TextBox>

            </li>
        </ul>
        <div>
            <asp:Button ID="Btn_ingresar" runat="server" Text="INICIAR SESION" OnClick="Btn_ingresar_Click" />
            <asp:Label ID="Label_usuario" runat="server" Text="Label" Visible="False"></asp:Label>
            <asp:Label ID="Label_id_usuario" runat="server" Text="Label" Visible="False"></asp:Label>
        </div>
        <br />
        <br />
        <br />
        <br />
        <br />
            <asp:SqlDataSource ID="SqlDS_Loguin" runat="server" ConnectionString="<%$ ConnectionStrings:sis_atencion_clienteConnectionString %>" SelectCommand="SELECT * FROM [usuarios] WHERE (([nombre_usuario] = @nombre_usuario) AND ([password] = @password))">
            <SelectParameters>
                <asp:ControlParameter ControlID="Txbx_username" Name="nombre_usuario" PropertyName="Text" Type="String" />
                <asp:ControlParameter ControlID="Txbx_password" Name="password" PropertyName="Text" Type="String" />
            </SelectParameters>
        </asp:SqlDataSource>
            <div>
                <asp:GridView ID="GridView_usuarios" runat="server" AutoGenerateColumns="False" DataKeyNames="id_usuario" DataSourceID="SqlDS_Loguin" Visible="False">
        <Columns>
            <asp:BoundField DataField="id_usuario" HeaderText="id_usuario" InsertVisible="False" ReadOnly="True" SortExpression="id_usuario" />
            <asp:BoundField DataField="nombre_usuario" HeaderText="nombre_usuario" SortExpression="nombre_usuario" />
            <asp:BoundField DataField="password" HeaderText="password" SortExpression="password" />
            <asp:BoundField DataField="rol_usuario" HeaderText="rol_usuario" SortExpression="rol_usuario" />
            <asp:BoundField DataField="estado_usuario" HeaderText="estado_usuario" SortExpression="estado_usuario" />
            <asp:BoundField DataField="fecha_creacion" HeaderText="fecha_creacion" SortExpression="fecha_creacion" />
            <asp:BoundField DataField="fecha_update" HeaderText="fecha_update" SortExpression="fecha_update" />
        </Columns>
    </asp:GridView>
            </div>
            <div>
                <asp:GridView ID="Gv_personalUsuario" runat="server" AutoGenerateColumns="False" DataSourceID="SqlDataDS_personalUsuario">
            <Columns>
                <asp:BoundField DataField="numero_ci" HeaderText="numero_ci" SortExpression="numero_ci" />
                <asp:BoundField DataField="nombre" HeaderText="nombre" SortExpression="nombre" />
                <asp:BoundField DataField="apellidos" HeaderText="apellidos" SortExpression="apellidos" />
            </Columns>
        </asp:GridView>
        <asp:SqlDataSource ID="SqlDataDS_personalUsuario" runat="server" ConnectionString="<%$ ConnectionStrings:sis_atencion_clienteConnectionString %>" SelectCommand="SELECT b.numero_ci, b.nombre, b.apellidos FROM usuarios AS a INNER JOIN personal AS b ON a.nombre_usuario = b.numero_ci WHERE (a.nombre_usuario = @nombre_usuario)">
            <SelectParameters>
                <asp:ControlParameter ControlID="Txbx_username" Name="nombre_usuario" PropertyName="Text" />
            </SelectParameters>
        </asp:SqlDataSource>
            </div>
            <asp:SqlDataSource ID="SqlDataSource2" runat="server"></asp:SqlDataSource>
       </form>
    </div>
        
    <script src="Styles/Bootstrap/js/bootstrap.min.js"></script>
    <script src="Scripts/JQuery-3-3-1.js"></script>
    
    
    
    <div>
        
    </div>
    
</body>
</html>

