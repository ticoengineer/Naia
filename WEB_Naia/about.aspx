<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="about.aspx.cs" Inherits="WEB_Naia.about" %>

<!--
Author: W3layouts
Author URL: http://w3layouts.com
Adaptada para Naia (Programación IV)
-->
<!doctype html>
<html lang="es">

<head>
  <!-- Required meta tags -->
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
  <title>Naia | Nosotros</title>
  <meta name="description" content="Quiénes somos, la historia de Naia y el equipo que la construye.">
  <link rel="icon" type="image/png" href="assets/images/favicon.png">
  <!-- google fonts: Inter, la tipografía de Naia -->
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
  <!-- Template CSS (colores y fuentes ya cambiados a los de Naia) -->
  <link rel="stylesheet" href="assets/css/style-starter.css">
  <!-- Ajustes propios de Naia -->
  <link rel="stylesheet" href="assets/css/naia.css">
</head>

<body>
  <!--header-->
<header id="site-header" class="fixed-top">
  <div class="container">
      <nav class="navbar navbar-expand-lg stroke">
          <a class="navbar-brand naia-brand" href="index.aspx">
              <img src="assets/images/naia-logo.png" alt="" class="naia-brand__logo">
              <span>Naia</span>
          </a>
          <button class="navbar-toggler  collapsed bg-gradient" type="button" data-toggle="collapse"
              data-target="#navbarTogglerDemo02" aria-controls="navbarTogglerDemo02" aria-expanded="false"
              aria-label="Abrir menú">
              <span class="navbar-toggler-icon fa icon-expand fa-bars"></span>
              <span class="navbar-toggler-icon fa icon-close fa-times"></span>
          </button>

          <div class="collapse navbar-collapse" id="navbarTogglerDemo02">
              <ul class="navbar-nav ml-auto">
                  <li class="nav-item">
                      <a class="nav-link" href="index.aspx">Inicio</a>
                  </li>
                  <li class="nav-item active">
                      <a class="nav-link" href="about.aspx">Nosotros <span class="sr-only">(actual)</span></a>
                  </li>
                  <li class="nav-item">
                      <a class="nav-link" href="services.aspx">Funciones</a>
                  </li>
                  <li class="nav-item">
                      <a class="nav-link" href="index.aspx#precios">Precios</a>
                  </li>
                  <li class="nav-item">
                      <a class="nav-link" href="contact.aspx">Contacto</a>
                  </li>
                  <li class="nav-item">
                      <a class="btn btn-style btn-primary naia-btn-login" href="<%= System.Configuration.ConfigurationManager.AppSettings["URL_APP_NAIA"] %>Login/frmLogin.aspx">Iniciar sesión</a>
                  </li>
              </ul>
          </div>
          <!-- toggle switch for light and dark theme -->
          <div class="mobile-position">
              <nav class="navigation">
                  <div class="theme-switch-wrapper">
                      <label class="theme-switch" for="checkbox" title="Modo claro / oscuro">
                          <input type="checkbox" id="checkbox">
                          <div class="mode-container">
                              <i class="gg-sun"></i>
                              <i class="gg-moon"></i>
                          </div>
                      </label>
                  </div>
              </nav>
          </div>
          <!-- //toggle switch for light and dark theme -->
      </nav>
  </div>
</header>
<!-- //header -->
<!-- about breadcrumb -->
<section class="w3l-about-breadcrumb text-center">
  <div class="breadcrumb-bg breadcrumb-bg-about py-sm-5 py-4">
      <div class="container py-2">
          <h2 class="title">Nosotros</h2>
          <ul class="breadcrumbs-custom-path mt-2">
              <li><a href="index.aspx">Inicio</a></li>
              <li class="active"><span class="fa fa-arrow-right mx-2" aria-hidden="true"></span> Nosotros </li>
          </ul>
      </div>
  </div>
</section>
<!-- //about breadcrumb -->
<!-- /content-6-->
<section class="w3l-content-6">
  <!-- /content-6-main-->
  <div class="content-6-mian py-5">
    <div class="container py-lg-5">
      <div class="content-info-in row">
        <div class="content-gd col-lg-5 pl-lg-4">
          <div class="title-content text-left mb-2">
            <h6 class="sub-title">Quiénes somos</h6>
            <h3 class="hny-title">Nacimos en un aula, pensando en todas.</h3>
          </div>
          <h4>Un proyecto de Ingeniería de Sistemas</h4>
        </div>
        <div class="content-gd col-lg-7 pl-lg-4 pl-lg-5 mt-lg-0 mt-md-5 mt-4">
          <p>Naia nació en el curso Programación IV de la carrera de Ingeniería de Sistemas. Como estudiantes vivimos
            el problema de cerca: el proyector que no funciona, el laboratorio sin Internet, la plataforma que no deja
            entrar. Los reportes se pierden entre mensajes y nadie sabe en qué quedaron.</p>
          <p class="mt-3 mb-3">Nuestra meta es que cada universidad tenga un solo canal oficial para su soporte técnico,
            con roles claros, catálogos que se adaptan a su campus y la trazabilidad completa de cada solicitud, sin
            tener que instalar ni mantener infraestructura propia.</p>
            <a href="services.aspx" class="read">Ver funciones</a>
        </div>
      </div>
    </div>
</section>
<!-- //content-6-->
<!-- feature1 -->
<section class="w3l-feature-1" id="historia">
  <div class="feature-1sec py-5">
    <div class="container py-lg-5">
      <div class="feature-1-content py-lg-3">
        <h4 class="sub-title">La historia de Naia</h4>
        <h3 class="hny-title two">Nuestra historia</h3>
        <p class="mt-3">Empezamos a principios de Septiembrede 2026 con una pregunta sencilla: ¿por qué es tan difícil
          saber en qué quedó un reporte de soporte en la universidad? En pocas semanas pasamos de la idea a un
          sistema que cubre todo el ciclo de un tiquete, desde que alguien lo reporta hasta que confirma que quedó resuelto.</p>
        <div class="history-grids">
          <div class="history-ifo">
            <h5 class="year">Sept 2026</h5>
            <p>La idea: una mesa de ayuda para universidades, ofrecida como servicio.</p>
          </div>
          <div class="history-ifo">
            <h5 class="year">Oct 2026</h5>
            <p>Nace la marca Naia y se diseña la base de datos, normalizada a la tercera forma normal.</p>
          </div>
          <div class="history-ifo">
            <h5 class="year">Nov 2026</h5>
            <p>El ciclo del tiquete: reportar, atender, conversar, resolver y confirmar.</p>
          </div>
          <div class="history-ifo">
            <h5 class="year">Dic 2026</h5>
            <p>Panel de administración: usuarios, catálogos, configuración y auditoría.</p>
          </div>
        </div>
      </div>
    </div>
  </div>
</section>
<!-- //feature1 -->
<section class="w3l-content-4">
  <!-- /content-6-section -->
  <div class="content-4-main py-5">
    <div class="container py-lg-4">
      <div class="content-info-in row">
        <div class="content-left col-lg-6 pr-lg-4 text-lg-right">
          <h6 class="sub-title">
            Lo que nos mueve</h6>
          <h3 class="hny-title">
            ¿Por qué Naia?</h3>
          <p class="mt-3">El soporte técnico de una universidad atiende a miles de personas con necesidades muy distintas.
            Naia ordena ese trabajo para que nadie se quede sin respuesta.</p>
          <img src="assets/images/app-login.jpg" class="img-fluid mt-3 radius-image" alt="Pantalla de inicio de sesión de Naia">
        </div>
        <div class="content-right col-lg-6 pl-lg-4">
          <div class="row content4-right-grids mb-lg-5 mb-4">
            <div class="col-md-2 content4-right-icon">
              <div class="content4-icon">
                <span class="fa fa-map-marker"></span>
              </div>
            </div>
            <div class="col-md-10 content4-right-info">
              <h6>Pensado para el campus</h6>
              <p>Distingue los problemas de un aula o un laboratorio de los de una plataforma en línea, y pide el lugar solo cuando hace falta.</p>
            </div>
          </div>
          <div class="row content4-right-grids mb-lg-5 mb-4">
            <div class="col-md-2 content4-right-icon">
              <div class="content4-icon">
                <span class="fa fa-smile-o"></span>
              </div>
            </div>
            <div class="col-md-10 content4-right-info">
              <h6>Fácil para quien reporta</h6>
              <p>Sin formularios técnicos: el usuario cuenta qué pasa con sus palabras y recibe cada avance.</p>
            </div>
          </div>
          <div class="row content4-right-grids mb-lg-5 mb-4">
            <div class="col-md-2 content4-right-icon">
              <div class="content4-icon">
                <span class="fa fa-tasks"></span>
              </div>
            </div>
            <div class="col-md-10 content4-right-info">
              <h6>Ordenado para TI</h6>
              <p>Prioridades con plazos, responsables con su carga de trabajo y una bandeja que muestra qué atender primero.</p>
            </div>
          </div>
          <div class="row content4-right-grids">
            <div class="col-md-2 content4-right-icon">
              <div class="content4-icon">
                <span class="fa fa-eye"></span>
              </div>
            </div>
            <div class="col-md-10 content4-right-info">
              <h6>Transparente</h6>
              <p>El historial de estados, la solución y la auditoría quedan a la vista de quien los necesita.</p>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</section>
<!-- //content-6-section -->
<!--/team-sec-->
<section class="w3l-team-main" id="equipo">
  <div class="team py-5">
    <div class="container py-lg-4">
      <div class="title-content text-center mb-lg-5 mb-4">
        <h6 class="sub-title">Nuestro equipo</h6>
        <h3 class="hny-title">Quiénes construyen Naia</h3>
      </div>
      <div class="row team-row justify-content-center">
        <div class="col-lg-4 col-sm-6 team-wrap">
          <div class="team-info text-center">
            <div class="column position-relative">
              <img src="assets/images/equipo-steven.jpg" alt="Ian Quesada" class="img-fluid team-image" />
            </div>
            <div class="column">
              <h3 class="name-pos">Steven Casco</h3>
              <p>Ingeniero de Software</p>
            </div>
          </div>
        </div>
        <!-- end team member -->
        <div class="col-lg-4 col-sm-6 team-wrap">
          <div class="team-info text-center">
            <div class="column position-relative">
              <img src="assets/images/equipo-ian.jpg" alt="Steven Casco" class="img-fluid team-image" />
            </div>
            <div class="column">
              <h3 class="name-pos">Ian Quesada</h3>
              <p>Director de Proyecto</p>
            </div>
          </div>
        </div>
        <!-- end team member -->
        <div class="col-lg-4 col-sm-6 team-wrap">
          <div class="team-info text-center">
            <div class="column position-relative">
              <img src="assets/images/equipo-jostin.jpg" alt="Jostin Solano" class="img-fluid team-image" />
            </div>
            <div class="column">
              <h3 class="name-pos">Jostin Solano</h3>
              <p>Ingeniero de Calidad</p>
            </div>
          </div>
        </div>
        <!-- end team member -->
      </div>
    </div>
  </div>
</section>
<!--//team-sec-->
<!--/services-->
<section class="w3l-services1">
  <div id="content-with-photo4-block" class="py-5">
    <div class="container py-md-5 py-3">
      <div class="cwp4-two row">
        <div class="cwp4-image col-lg-6 pr-lg-5 mb-lg-0 mb-5">
          <img src="assets/images/naia-marca.jpg" class="img-curve img-fluid" alt="Logo de Naia: un círculo sobre dos hojas" />
        </div>
        <div class="cwp4-text col-lg-6">
          <h6 class="sub-title">Nuestra marca</h6>
          <h3 class="hny-title">Crecimiento y acompañamiento</h3>
          <p>El logo de Naia es un círculo lavanda sobre dos hojas: la persona que pide ayuda y el equipo que la
            acompaña hasta resolver el problema. Los colores son tranquilos a propósito, porque reportar una falla
            no debería ser estresante.
          </p>
          <ul class="cont-4">
            <li><span class="fa fa-check"></span>Claridad</li>
            <li><span class="fa fa-check"></span>Acompañamiento</li>
            <li><span class="fa fa-check"></span>Transparencia</li>
            <li><span class="fa fa-check"></span>Seguridad</li>
            <li><span class="fa fa-check"></span>Orden</li>
            <li><span class="fa fa-check"></span>Respeto por los datos</li>
          </ul>
        </div>
      </div>
    </div>
  </div>
</section>
<!--//services-->
<!-- footer-28 block -->
<section class="w3l-footer">
  <footer class="footer-28">
    <div class="footer-bg-layer">
      <div class="container py-lg-3">
        <div class="row footer-top-28">
          <div class="col-lg-6 col-md-5 footer-list-28 mt-5">
            <a class="naia-brand naia-brand--footer" href="index.aspx">
              <img src="assets/images/naia-logo.png" alt="" class="naia-brand__logo"><span>Naia</span>
            </a>
            <p class="naia-footer-lema">Mesa de ayuda para universidades. Cada solicitud con un número, un responsable y un historial.</p>
            <ul>
              <li>
                <p><strong>Ubicación</strong> : San José, Costa Rica</p>
              </li>
              <li>
                <p><strong>Correo</strong> : <a href="mailto:naiainc.cr@gmail.com">naiainc.cr@gmail.com</a></p>
              </li>
              <li>
                <p><strong>Horario</strong> : lunes a viernes, 8:00 a. m. a 5:00 p. m.</p>
              </li>
            </ul>

            <div class="main-social-footer-28 mt-3">
              <ul class="social-icons">
                <li class="github">
                  <a href="https://github.com/ticoengineer/Naia" target="_blank" rel="noopener" title="Código en GitHub">
                    <span class="fa fa-github" aria-hidden="true"></span>
                  </a>
                </li>
                <li class="mail">
                  <a href="mailto:naiainc.cr@gmail.com" title="Escríbenos">
                    <span class="fa fa-envelope" aria-hidden="true"></span>
                  </a>
                </li>
              </ul>
            </div>
          </div>
          <div class="col-lg-6 col-md-7">
            <div class="row">
              <div class="col-sm-4 col-6 footer-list-28 mt-5">
                <h6 class="footer-title-28">Naia</h6>
                <ul>
                  <li><a href="about.aspx">Nosotros</a></li>
                  <li><a href="about.aspx#historia">Historia</a></li>
                  <li><a href="services.aspx">Funciones</a></li>
                  <li><a href="index.aspx#precios">Precios</a></li>
                </ul>
              </div>
              <div class="col-sm-4 col-6 footer-list-28 mt-5">
                <h6 class="footer-title-28">Accesos</h6>
                <ul>
                  <li><a href="<%= System.Configuration.ConfigurationManager.AppSettings["URL_APP_NAIA"] %>Login/frmLogin.aspx">Iniciar sesión</a></li>
                  <li><a href="<%= System.Configuration.ConfigurationManager.AppSettings["URL_APP_NAIA"] %>RegistroInstitucion/frmRegistroInstitucion.aspx">Registrar universidad</a></li>
                  <li><a href="contact.aspx">Contacto</a></li>
                </ul>
              </div>
              <div class="col-sm-4 footer-list-28 mt-5">
                <h6 class="footer-title-28">Beneficios</h6>
                <ul>
                  <li><a href="index.aspx#beneficios">Tiempos de atención</a></li>
                  <li><a href="index.aspx#beneficios">Auditoría</a></li>
                  <li><a href="index.aspx#roles">Roles</a></li>
                  <li><a href="services.aspx">Panel de soporte</a></li>
                </ul>
              </div>
            </div>
          </div>
        </div>
      </div>


      <div class="midd-footer-28 align-center py-lg-4 py-3 mt-5">
        <div class="container">
          <p class="copy-footer-28 text-center"> &copy; 2026 Naia Inc. Todos los derechos reservados. Design by <a
            href="https://w3layouts.com/" target="_blank">
            W3layouts</a>
           </p>
        </div>
      </div>
    </div>
  </footer>

  <!-- move top -->
  <button onclick="topFunction()" id="movetop" title="Volver arriba">
    &#10548;
  </button>
  <script>
// When the user scrolls down 20px from the top of the document, show the button
window.onscroll = function () {
    scrollFunction()
};

function scrollFunction() {
    if (document.body.scrollTop > 20 || document.documentElement.scrollTop > 20) {
        document.getElementById("movetop").style.display = "block";
    } else {
        document.getElementById("movetop").style.display = "none";
    }
}

// When the user clicks on the button, scroll to the top of the document
function topFunction() {
    document.body.scrollTop = 0;
    document.documentElement.scrollTop = 0;
}
</script>
  <!-- /move top -->
</section>
<!-- //footer-28 block -->

  <!-- Template JavaScript -->
  <script src="assets/js/jquery-3.3.1.min.js"></script>
  <script src="assets/js/theme-change.js"></script>
  <!-- disable body scroll which navbar is in active -->
  <script>
    $(function () {
      $('.navbar-toggler').click(function () {
        $('body').toggleClass('noscroll');
      })
    });
  </script>

  <!--/MENU-JS-->
  <script>
$(window).on("scroll", function () {
    var scroll = $(window).scrollTop();

    if (scroll >= 80) {
        $("#site-header").addClass("nav-fixed");
    } else {
        $("#site-header").removeClass("nav-fixed");
    }
});

//Main navigation Active Class Add Remove
$(".navbar-toggler").on("click", function () {
    $("header").toggleClass("active");
});
$(document).on("ready", function () {
    if ($(window).width() > 991) {
        $("header").removeClass("active");
    }
    $(window).on("resize", function () {
        if ($(window).width() > 991) {
            $("header").removeClass("active");
        }
    });
});
</script>
  <!--//MENU-JS-->

  <script src="assets/js/bootstrap.min.js"></script>

</body>
</html>

