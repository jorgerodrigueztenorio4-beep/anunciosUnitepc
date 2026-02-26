<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Default.aspx.cs" Inherits="_Default" Async="true" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            INGRESE NUMERO TARJETA <asp:TextBox ID="TxBx_cardNumber" runat="server"></asp:TextBox><br />
            INGRESE NUMERO CI <asp:TextBox ID="TxBx_identityNumber" runat="server"></asp:TextBox><br />
            INGRESE NUMERO NOMBRE VISITA <asp:TextBox ID="TxBx_fullname" runat="server"></asp:TextBox><br />
            INGRESE NUMERO TELEFONO <asp:TextBox ID="TxBx_phoneNumber" runat="server"></asp:TextBox><br />
        </div>

        <div>

            <asp:Button ID="Button1" runat="server" Text="Button" OnClick="Button1_Click" />
        </div>
        <asp:Label ID="Label1" runat="server" Text="Label"></asp:Label>
        <br />
        <asp:Label ID="Label2" runat="server" Text="Label"></asp:Label>
    </form>
</body>
</html>
