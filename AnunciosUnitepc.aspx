<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPagePantalla.master" AutoEventWireup="true" CodeFile="AnunciosUnitepc.aspx.cs" Inherits="AnunciosUnitepc" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
     
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
    <asp:Label ID="Label1" runat="server" Text="Label" Visible="false"></asp:Label>

    <div class="container-fluid">
        <div class="row">
            <div ><h2 class="titulos">HORARIOS BLOQUE FLORIDA NORTE</h2></div>

            <img class="img-fron" src="imagenes/logoUnitepc-2025.png" alt="Imagen sin fondo" style="height: 80px; margin-left: auto; margin-right: 30px; background-color: transparent;" />
        </div>

<%--        <div class="header-tv">
    <div class="header-left">
        <h1>HORARIOS BLOQUE FLORIDA NORTE</h1>
        <span id="fechaActual"></span>
    </div>

    <div class="header-right">
        <img src="imagenes/logoUnitepc-2025.png" />
    </div>
</div>--%>

        <div class="row">

            <div class="col col-4 h-100">
                <div id="carouselUnitepc" class="carousel slide" data-ride="carousel">

                    <div class="carousel-inner">
                        <div class="carousel-item active">
                            <img class="d-block img-fluid" src="imagenes/1.jpg" alt="First slide">
                        </div>
                        <div class="carousel-item">
                            <img class="d-block img-fluid" src="imagenes/2.jpg" alt="Second slide">
                        </div>
                        <div class="carousel-item">
                            <img class="d-block img-fluid" src="imagenes/3.jpg" alt="Third slide">
                        </div>
                        <div class="carousel-item">
                            <img class="d-block img-fluid" src="imagenes/4.jpg" alt="Third slide">
                        </div>
                        <div class="carousel-item">
                            <img class="d-block img-fluid" src="imagenes/5.jpg" alt="Third slide">
                        </div>
                        <div class="carousel-item">
                            <img class="d-block img-fluid" src="imagenes/6.jpg" alt="Third slide">
                        </div>
                        <div class="carousel-item">
                            <img class="d-block img-fluid" src="imagenes/7.jpg" alt="Third slide">
                        </div>
                        <div class="carousel-item">
                            <img class="d-block img-fluid" src="imagenes/8.jpg" alt="Third slide">
                        </div>
                        <div class="carousel-item">
                            <img class="d-block img-fluid" src="imagenes/9.jpeg" alt="Third slide">
                        </div>
                        <div class="carousel-item">
                            <img class="d-block img-fluid" src="imagenes/10.jpeg" alt="Third slide">
                        </div>
                        <div class="carousel-item">
                            <img class="d-block img-fluid" src="imagenes/mision vision.jpg" alt="Third slide">
                        </div>
                        <div class="carousel-item">
                            <img class="d-block img-fluid" src="imagenes/medicina_img.jpg" alt="Third slide">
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

            <div class="col col-8">

                <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                    
                    <ContentTemplate>

                        <%--<asp:Timer ID="Timer1" runat="server" Interval="20000" OnTick="Timer1_Tick"></asp:Timer>--%>

                        <table class="table table-sm table-hover text-center align-content-center grid-custom-th">
                            <tr>
                                <th style="width:5%">HORA INICIO</th>
                                <th style="width:5%">HORA FIN</th>
                                <th style="width:10%">DOCENTE</th>
                                <th style="width:15%">CARRERA</th>
                                <th style="width:20%">AULA</th>
                                <th style="width:15%">MATERIA</th>
                                <th style="width:5%">GRUPO</th>
                                <th style="width:10%">TEORICO - PRACTICO</th>

                            </tr>
                        </table>

                    </ContentTemplate>

                </asp:UpdatePanel>
                

                <div class="marquee-container" style="height:90%;">

                    <div class="marquee-content">

                        <div class="gridview-container h-100">
                           <%-- <asp:GridView ID="Gv_Horarios" runat="server" CssClass="table table-sm table-hover  text-center align-content-center grid-custom" OnRowDataBound ="Gv_Horarios_RowDataBound" 
                                     Font-Bold="True" Font-Size="Large" ForeColor="White" GridLines="None" Style="width:100%;">
                            </asp:GridView>--%>
                                <asp:GridView 
                                    ID="gv_horario" 
                                    runat="server" 
                                    CssClass="table table-sm table-hover  text-center align-content-center grid-custom" 
                                    OnRowDataBound ="gv_horario_RowDataBound" 
                                    AutoGenerateColumns="False" 
                                    DataSourceID="sql_ds_horariotvs">
            <Columns>
                <asp:BoundField DataField="HoraInicio" HeaderText="HoraInicio" SortExpression="HoraInicio" />
                <asp:BoundField DataField="HoraFin" HeaderText="HoraFin" SortExpression="HoraFin" />
                <asp:BoundField DataField="Docente" HeaderText="Docente" ReadOnly="True" SortExpression="Docente" />
                <asp:BoundField DataField="Carrera" HeaderText="Carrera" SortExpression="Carrera" />
                <asp:BoundField DataField="AulaOLaboratorio" HeaderText="AulaOLaboratorio" SortExpression="AulaOLaboratorio" />
                <asp:BoundField DataField="Materia" HeaderText="Materia" SortExpression="Materia" />
                <asp:BoundField DataField="Grupo" HeaderText="Grupo" SortExpression="Grupo" />
                <asp:BoundField DataField="TipoDeClase" HeaderText="TipoDeClase" ReadOnly="True" SortExpression="TipoDeClase" />
                <asp:BoundField DataField="Observaciones" HeaderText="Observaciones" ReadOnly="True" SortExpression="Observaciones" Visible="false" />
            </Columns>
        </asp:GridView>
                        </div>

                    </div>

                </div>
            </div>

        </div>

    </div>

    <div class="row">
    
        <asp:SqlDataSource ID="sql_ds_horariotvs" runat="server" ConnectionString="<%$ ConnectionStrings:ConexionUnitepc %>" SelectCommand="SELECT 
    i.hra_inicio AS HoraInicio, 
    i.hra_fin AS HoraFin, 
    (p.nombres + ' ' + p.primerApellido + ' ' + p.segundoApellido) AS Docente, 
    tc.CARDES AS Carrera, 
    i.aula_o_lab AS AulaOLaboratorio, 
    i.Materia AS Materia, 
    i.grupo AS Grupo, 
    CASE 
        WHEN i.tipo_clase = 'T' THEN 'Teórica' 
        WHEN i.tipo_clase = 'P' THEN 'Práctica' 
        ELSE i.tipo_clase 
    END AS TipoDeClase, 
    CASE 
        WHEN i.hr_ingreso IS NULL AND i.hr_salida IS NULL THEN 'Clases por Cursar' 
        WHEN i.hr_ingreso IS NOT NULL AND i.hr_salida IS NULL THEN 'Clase en Curso' 
        WHEN i.hr_ingreso IS NOT NULL AND i.hr_salida IS NOT NULL AND i.hr_ingreso = i.hr_salida THEN 'Verificar el Aula' 
        ELSE 'Clase en Curso o Por Cursar' 
    END AS Observaciones 
FROM tb_ing_sal i 
JOIN tb_personal p ON i.ci_doc = p.ci 
JOIN tb_carreras tc ON i.carrera = tc.CARSIGLA 
WHERE p.gestion = '1-2026' 
  AND CONVERT(VARCHAR, i.hora_registro, 103) = CONVERT(VARCHAR, GETDATE(), 103) 
  AND i.bloque = '1' 
  AND i.gestion = '1-2026' 
  AND i.dia = (
      SELECT CASE DATENAME(WEEKDAY, GETDATE()) 
          WHEN 'Monday' THEN 'Lunes' 
          WHEN 'Tuesday' THEN 'Martes' 
          WHEN 'Wednesday' THEN 'Miercoles' 
          WHEN 'Thursday' THEN 'Jueves' 
          WHEN 'Friday' THEN 'Viernes' 
          WHEN 'Saturday' THEN 'Sabado' 
          WHEN 'Sunday' THEN 'Domingo' END
  ) 
  AND NOT (i.hr_ingreso IS NOT NULL AND i.hr_salida IS NOT NULL AND i.hr_ingreso &lt;&gt; i.hr_salida) 
ORDER BY i.hra_inicio"></asp:SqlDataSource>
        <asp:GridView ID="Gv_horaInicioClases" runat="server"></asp:GridView>
    </div>


    <script type="text/javascript">
        $('.carousel').carousel({
            interval: 2000
        })
    </script>

    <script>

        setInterval(function () {
            location.reload();
        }, 300000);

        document.addEventListener("DOMContentLoaded", function () {
            function scrollMarquee() {
                let content = document.querySelector(".marquee-content");
                let containerHeight = document.querySelector(".marquee-container").offsetHeight;
                let contentHeight = content.offsetHeight;
                content.style.top = containerHeight + "px";

                function animate() {
                    let top = parseFloat(content.style.top);
                    if ((top) <= -contentHeight) {
                        content.style.top = containerHeight + "px"; // Reiniciar la animación
                    } else {
                        content.style.top = (top - 1) + "px"; // Mover hacia arriba
                    }
                    requestAnimationFrame(animate);
                }

                animate();
            }

            scrollMarquee();
        });
    </script>

    <script>
        function MensajeInicioClase(mensaje) {
            mensajeAudio(mensaje)
            w.focus()
            setTimeout(function () {
                w.close();
            }, 5000)

        }
        function mensajeAudio(mensaje) {
            //const synth = window.speechSynthesis;
            //const utterThis = new SpeechSynthesisUtterance(mensaje);
            //utterThis.lang = 'es-ES';
            //synth.speak(utterThis);
            try {
                if (!window.speechSynthesis) {
                    console.error("API de síntesis de voz no soportada");
                    return;
                }

                // Espera a que las voces estén cargadas si es necesario
                const synth = window.speechSynthesis;
                let voices = synth.getVoices();

                if (voices.length === 0) {
                    synth.onvoiceschanged = function () {
                        voices = synth.getVoices();
                        speakMessage();
                    };
                } else {
                    speakMessage();
                }

                function speakMessage() {
                    const utterThis = new SpeechSynthesisUtterance(mensaje);
                    utterThis.lang = 'es-ES';

                    // Intenta encontrar una voz en español
                    const spanishVoice = voices.find(voice => voice.lang.includes('es'));
                    if (spanishVoice) {
                        utterThis.voice = spanishVoice;
                    }

                    synth.speak(utterThis);

                    // Manejo de eventos para depuración
                    utterThis.onerror = function (event) {
                        console.error('Error en síntesis de voz:', event.error);
                    };
                }
            } catch (error) {
                console.error("Error en mensajeAudio:", error);
            }
        }

        function ProcesarMensajes(mensajes) {
            let index = 0;

            console.log('los mensajes-->', mensajes);

            for (let mensaje of mensajes) {
                setTimeout(mensajeAudio(mensaje), 4000);
                //setTimeout(mensajeAudio(mensaje);
            }

        }
    </script>

    <style>
    @media screen and (min-width: 1920px) {
        body {
            font-size: 1.2rem;
        }

        .titulos {
            font-size: 2.5rem;
        }

        .img-fron {
            height: 100px !important;
        }

        .marquee-container {
            height: 400px;
        }
    }
</style>


</asp:Content>

