<%--<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPagePantalla.master" AutoEventWireup="true" CodeFile="AnunciosUnitepc.aspx.cs" Inherits="AnunciosUnitepc" %>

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
--%>

<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPagePantalla.master" AutoEventWireup="true" CodeFile="AnunciosUnitepc.aspx.cs" Inherits="AnunciosUnitepc" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <style>
        :root {
            --azul-unitepc: #440066;
            --rojo-suave: #ffebf0; /* Para clases por cursar */
            --verde-suave: #e8f5e9; /* Para clases en curso */
            --texto-oscuro: #2c3e50;
        }

        body {
            background-color: #e9ecef;
            font-family: 'Segoe UI', Roboto, sans-serif;
            margin: 0;
            overflow: hidden;
        }

        /* Header con Estilo */
        .header-unitepc {
            background: #ffffff;
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 10px 30px;
            border-bottom: 3px solid #440066;
            width: 100%;
        }

        .titulos {
            color: #440066 !important; /* Azul institucional Unitepc */
            font-weight: 900 !important; /* Grosor máximo */
            text-transform: uppercase;
            margin: 0;
            font-size: 2.2rem;
            letter-spacing: -1px;
            /* Esto asegura que se vea aunque el fondo sea claro */
            text-shadow: 1px 1px 0px rgba(255,255,255,0.5);
            display: inline-block;
            padding: 5px 15px;
            border-left: 8px solid #440066; /* Una barra lateral para darle estilo */
        }

        /* Contenedor Principal */
        .main-grid {
            padding: 20px;
            display: grid;
            grid-template-columns: 30% 70%;
            gap: 25px;
            height: calc(100vh - 120px);
        }

        /* Carrusel Estilizado */
        .carousel-container {
            border-radius: 20px;
            overflow: hidden;
            box-shadow: 0 15px 35px rgba(0,0,0,0.2);
            height: 100%;
        }

        .carousel-item img {
            height: 80vh;
            object-fit: cover;
        }

        /* Tabla de Horarios */
        .schedule-container {
            background: white;
            border-radius: 20px;
            overflow: hidden;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
            display: flex;
            flex-direction: column;
        }

        .table-header-fix {
            background: var(--azul-unitepc);
            color: white;
            margin: 0;
            table-layout: fixed;
            width: 100%;
        }

            .table-header-fix th {
                padding: 20px 10px;
                text-transform: uppercase;
                font-size: 0.9rem;
                letter-spacing: 1px;
                border: none;
            }

        .marquee-container {
            flex-grow: 1;
            position: relative;
            overflow: hidden; /* Esto es vital */
            height: 70vh; /* Ajusta según necesites */
            background: white;
        }

       .marquee-content {
    position: absolute;
    width: 100%;
    top: 0;
    left: 0;
    /* Elimina cualquier height: 100% que puedas tener aquí */
    height: auto !important; 
    display: block;
    will-change: transform;
}

.grid-custom {
    width: 100%;
    /* Esto asegura que el GridView no se comprima */
    table-layout: fixed; 
}

            /* Estilo de las Filas (GridView) */
            .grid-custom td {
                padding: 18px 10px !important;
                font-size: 2rem;
                font-weight: 700; /* Letra más gruesa para que se note */
                color: #1a1a1a !important; /* COLOR NEGRO/OSCURO FORZADO */
                border-bottom: 1px solid #f0f0f0;
                text-align: center;
            }

            .grid-custom td {
                padding: 18px 10px !important;
                font-size: 1.05rem;
                font-weight: 600;
                color: var(--texto-oscuro);
                border-bottom: 1px solid #f0f0f0;
                text-align: center;
            }

        /* --- CLASES DE ESTADO (Aplica esto en tu RowDataBound del C#) --- */
        /* En tu C#, si la fila es 'En curso', agrégale la clase CSS 'row-en-curso' */
        .row-en-curso {
            background-color: var(--verde-suave) !important;
            border-left: 8px solid #2e7d32;
        }

        .row-por-cursar {
            background-color: var(--rojo-suave) !important;
            border-left: 8px solid #c62828;
        }

        @media screen and (min-width: 1920px) {
            .titulos {
                font-size: 3rem;
            }

            .grid-custom td {
                font-size: 1.4rem;
                padding: 25px 10px !important;
            }

            .table-header-fix th {
                font-size: 2rem;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>

    <div class="header-unitepc">
        <h2 class="titulos">Horarios Bloque Florida Norte</h2>
        <img src="imagenes/logoUnitepc-2025.png" alt="Logo" style="height: 80px;" />
    </div>

    <div class="main-grid">
        <div class="carousel-container">
            <div id="carouselUnitepc" class="carousel slide h-100" data-ride="carousel" data-interval="3000">
                <div class="carousel-inner h-100">
                    <div class="carousel-item active">
                        <img class="d-block w-100" src="imagenes/1.jpg">
                    </div>
                    <div class="carousel-item">
                        <img class="d-block w-100" src="imagenes/2.jpg">
                    </div>
                    <div class="carousel-item">
                        <img class="d-block w-100" src="imagenes/3.jpg">
                    </div>
                </div>
            </div>
        </div>

        <div class="schedule-container">
            <table class="table-header-fix">
                <thead>
                    <tr>
                        <th style="width: 10%; text-align: center;">Hora</th>
                        <%--<th style="width: 10%">Fin</th>--%>
                        <th style="width: 20%; text-align: center;">Docente</th>
                        <th style="width: 15%; text-align: center;">Carrera</th>
                        <th style="width: 15%; text-align: center;">Aula</th>
                        <th style="width: 20%; text-align: center;">Materia</th>
                        <th style="width: 10%; text-align: center;">Tipo</th>
                    </tr>
                </thead>
            </table>

            <div class="marquee-container" style="height: 75vh; overflow: hidden; position: relative;">
                <div class="marquee-content" id="movimiento">
                    <%--   <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                        <ContentTemplate>--%>
                    <%-- <asp:GridView ID="gv_horario" runat="server" AutoGenerateColumns="False"
                                CssClass="grid-custom" GridLines="None" ShowHeader="false" DataSourceID="sql_ds_horariotvs"
                                OnRowDataBound="gv_horario_RowDataBound">
                                <Columns>
                                    <asp:BoundField DataField="HoraInicio" ItemStyle-Width="10%" />
                                    <asp:BoundField DataField="HoraFin" ItemStyle-Width="10%" />
                                    <asp:BoundField DataField="Docente" ItemStyle-Width="20%" />
                                    <asp:BoundField DataField="Carrera" ItemStyle-Width="15%" />
                                    <asp:BoundField DataField="AulaOLaboratorio" ItemStyle-Width="15%" />
                                    <asp:BoundField DataField="Materia" ItemStyle-Width="20%" />
                                    <asp:BoundField DataField="TipoDeClase" ItemStyle-Width="10%" />
                                </Columns>
                            </asp:GridView>--%>
                    <asp:GridView ID="gv_horario" 
                        runat="server" 
                        AutoGenerateColumns="False"
                        CssClass="grid-custom" 
                        GridLines="Horizontal" 
                        ShowHeader="false" 
                        DataSourceID="sql_ds_horariotvs"
                        OnRowDataBound="gv_horario_RowDataBound"
                        Width="100%" 
                        >
                        <Columns>


                            <asp:TemplateField ItemStyle-Width="10%">
                                <ItemTemplate>
                                    <%# Eval("HoraInicio") + " - " + Eval("HoraFin") %>
                                </ItemTemplate>
                            </asp:TemplateField>


                            <asp:BoundField DataField="Docente" ItemStyle-Width="20%" />


                            <asp:BoundField DataField="Carrera" ItemStyle-Width="15%" />


                            <asp:BoundField DataField="AulaOLaboratorio" ItemStyle-Width="15%" />


                            <asp:BoundField DataField="Materia" ItemStyle-Width="20%" />


                            <asp:TemplateField ItemStyle-Width="10%">
                                <ItemTemplate>
                                    <%# Eval("TipoDeClase") %>
                                </ItemTemplate>
                            </asp:TemplateField>

                        </Columns>
                    </asp:GridView>
                    <%--</ContentTemplate>
                    </asp:UpdatePanel>--%>
                </div>
            </div>
        </div>
    </div>

    <asp:SqlDataSource ID="sql_ds_horariotvs" runat="server" ConnectionString="<%$ ConnectionStrings:ConexionUnitepc %>" SelectCommand="SELECT 
    i.hra_inicio AS HoraInicio, 
    i.hra_fin AS HoraFin, 
    REPLACE((p.nombres + ' ' + p.primerApellido + ' ' + p.segundoApellido), 'a a a', 'Sin docente asignado') AS docente, 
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

  AND CAST(i.hra_fin AS TIME) &gt; CAST(DATEADD(MINUTE, -60, GETDATE()) AS TIME)
  
  -- 2. Límite hacia adelante: Mostrar solo clases que inicien en las próximas 3 horas
  AND CAST(i.hra_inicio AS TIME) &lt; CAST(DATEADD(HOUR,3, GETDATE()) AS TIME)

  AND NOT (i.hr_ingreso IS NOT NULL AND i.hr_salida IS NOT NULL AND i.hr_ingreso &lt;&gt; i.hr_salida) 
ORDER BY i.hra_inicio"></asp:SqlDataSource>

   <script type="text/javascript">
       var pos = 0;
       var step = 1.0; // Velocidad un poco más rápida para probar
       var animationId;

       function initMarquee() {
           const content = document.getElementById("movimiento");
           const container = document.querySelector(".marquee-container");

           if (!content || !container) return;

           // IMPORTANTE: Medimos la altura total real del GridView
           var alturaTotalGrid = content.scrollHeight;
           var alturaVentana = container.offsetHeight;

           // Posición inicial: empezar justo desde abajo de la ventana
           pos = alturaVentana;

           function animate() {
               pos -= step;

               // EL SECRETO: Reiniciar solo cuando el final de la tabla 
               // haya superado el tope superior de la ventana
               if (pos < -alturaTotalGrid) {
                   pos = alturaVentana;
               }

               content.style.transform = `translateY(${pos}px)`;
               animationId = requestAnimationFrame(animate);
           }

           if (animationId) cancelAnimationFrame(animationId);
           animate();
       }

       window.onload = initMarquee;
</script>
</asp:Content>
