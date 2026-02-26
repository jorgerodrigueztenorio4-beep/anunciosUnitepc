<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPagePantalla.master" AutoEventWireup="true" CodeFile="PantallaAnunciosV2.aspx.cs" Inherits="PantallaAnunciosV2" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
    <div class="container-fluid">
        <div class="mt-3 mr-4 mb-3">
            <asp:Label ID="Lbl_mensaje" runat="server" Text="" CssClass="h2"></asp:Label>
            <div class="row">
                <div class="col-sm-6 col-md-6 col-lg-6 text-center">
                    <div id="carouselExampleIndicators" class="carousel slide" data-ride="carousel">
                        <ol class="carousel-indicators">
                            <li data-target="#carouselExampleIndicators" data-slide-to="0" class="active"></li>
                            <li data-target="#carouselExampleIndicators" data-slide-to="1"></li>
                            <li data-target="#carouselExampleIndicators" data-slide-to="2"></li>
                        </ol>
                        <div class="carousel-inner" >
                            <div class="carousel-item active">
                                <img class="d-block w-100 h-100 img-fluid" src="imagenes/ing_comercial.jpg" alt="First slide">
                            </div>
                            <div class="carousel-item">
                                <img class="d-block w-100 h-100 img-fluid" src="imagenes/ing_sistemas.jpg" alt="Second slide">
                            </div>
                            <div class="carousel-item">
                                <img class="d-block w-100 h-100 img-fluid" src="imagenes/veterinaria.jpg" alt="Third slide">
                            </div>
                            <div class="carousel-item">
                                <img class="d-block w-100 h-100 img-fluid" src="imagenes/derecho.jpg" alt="Third slide">
                            </div>
                            <div class="carousel-item">
                                <img class="d-block w-100 h-100 img-fluid" src="imagenes/ing_biomedica.jpg" alt="Third slide">
                            </div>
                        </div>
                        <a class="carousel-control-prev" href="#carouselExampleIndicators" role="button" data-slide="prev">
                            <span class="carousel-control-prev-icon" aria-hidden="true"></span>
                            <span class="sr-only">Previous</span>
                        </a>
                        <a class="carousel-control-next" href="#carouselExampleIndicators" role="button" data-slide="next">
                            <span class="carousel-control-next-icon" aria-hidden="true"></span>
                            <span class="sr-only">Next</span>
                        </a>
                    </div>
                </div>
                <div class="col-sm-6 col-md-6 col-lg-6 w-100">
                    <asp:UpdatePanel ID="UpdatePanel1" runat="server">

                        <ContentTemplate>
                            <asp:Timer runat="server" Interval="5000" OnTick="Btn_actuliza_Click" ID="TmrTurnos"></asp:Timer>

                            <div id="horarios" class="row">
                                <asp:GridView ID="GridViewHorarios" runat="server" CssClass="table table-sm table-bordered table-hover w-100 h-100" BackColor="#8048a5" BorderColor="#6600CC" BorderStyle="Double" Font-Bold="True" Font-Size="Large" ForeColor="White"></asp:GridView>
                                <asp:SqlDataSource ID="SqlDataSourceHorarios" runat="server"></asp:SqlDataSource>
                            </div>

                        </ContentTemplate>
                    </asp:UpdatePanel>
                </div>
            </div>
            <div class="row">
                <div class="col-12">
                    <marquee>UNIVERSIDAD TÉCNICA PRIVADA COSMOS - CAMPUS FLORIDA NORTE</marquee>
                    <asp:TextBox ID="TxBx_campus_id" runat="server" Text="1" Visible="false"></asp:TextBox>
                    <asp:Button ID="Btn_actuliza" runat="server" Text="" OnClick="Btn_actuliza_Click" />
                </div>
            </div>
        </div>
    </div>

    <script type="text/javascript">
        $('.carousel').carousel({
            interval: 2000
        })
    </script>
    <script>
        function TurnoGenerado(turno) {
            //window.location.href = "EmisionTicketsOficial.aspx";
            var audio = turno
            mensajeAudio(turno)
            //var w = window.open('', '', 'toolbar=yes,scrollbars=no,resizable=yes,top=500,left=500,width=300,height=300, fontsize=200')
            //w.document.write(turno)
            w.focus()
            setTimeout(function () {
                w.close();
            }, 5000)

        }
        function mensajeAudio(turno) {
            const synth = window.speechSynthesis;
            const utterThis = new SpeechSynthesisUtterance(turno);
            utterThis.lang = 'es-ES';
            synth.speak(utterThis);
        }
    </script>
</asp:Content>

