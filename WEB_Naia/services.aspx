<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="services.aspx.cs" Inherits="WEB_Naia.services" %>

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
  <title>Naia | Funciones</title>
  <meta name="description" content="Funciones de Naia para usuarios, soporte técnico y administración.">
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
                  <li class="nav-item">
                      <a class="nav-link" href="about.aspx">Nosotros</a>
                  </li>
                  <li class="nav-item active">
                      <a class="nav-link" href="services.aspx">Funciones <span class="sr-only">(actual)</span></a>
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
          <h2 class="title">Funciones</h2>
          <ul class="breadcrumbs-custom-path mt-2">
              <li><a href="index.aspx">Inicio</a></li>
              <li class="active"><span class="fa fa-arrow-right mx-2" aria-hidden="true"></span> Funciones </li>
          </ul>
      </div>
  </div>
</section>
<!-- //about breadcrumb -->
<!-- /services-->
<!-- /services-grids-->
<section class="w3l-content-with-photo-4">
  <!-- /content-grids-->
  <div class="content-photo-info py-5">
    <div class="container py-lg-5">
      <!-- /row-->
      <div class="content-photo-grids row mt-0">
        <div class="photo-6-inf-left col-lg-6 pr-lg-4">
          <img src="assets/images/app-reportar.jpg" class="img-fluid radius-image" alt="Formulario para reportar un problema en Naia">
        </div>
        <div class="photo-6-inf-right col-lg-6 text-left pl-lg-5 mt-lg-0 mt-4">
          <h6 class="sub-title">01</h6>
          <h3 class="hny-title">Reportar un problema en segundos</h3>
          <p class="mt-3 mb-3">Desde el inicio, el estudiante o profesor toca "Reportar un problema" y se abre un panel con cuatro preguntas sencillas. No hace falta saber de tecnología.</p>
          <ul class="naia-lista"><li><span class="fa fa-check"></span>¿Qué pasa?, en una frase</li><li><span class="fa fa-check"></span>Tipo de problema y lugar del campus</li><li><span class="fa fa-check"></span>Número de tiquete al instante</li></ul>
        </div>
      </div>
      <!-- //row-->
      <!-- /row-->
      <div class="content-photo-grids row">
        <div class="photo-6-inf-right col-lg-6 text-left pr-lg-5 mt-lg-0 mt-4 two-order">
          <h6 class="sub-title">02</h6>
          <h3 class="hny-title">Seguir cada solicitud hasta el final</h3>
          <p class="mt-3 mb-3">El usuario ve sus solicitudes abiertas, quién las atiende y el último mensaje. Cuando soporte las marca como resueltas aparecen en "Necesitan tu confirmación".</p>
          <ul class="naia-lista"><li><span class="fa fa-check"></span>Conversación con el técnico</li><li><span class="fa fa-check"></span>Confirmar o reabrir con un motivo</li><li><span class="fa fa-check"></span>Historial de solicitudes cerradas</li></ul>
        </div>
        <div class="photo-6-inf-left col-lg-6 pr-lg-4 one-order">
          <img src="assets/images/app-inicio-usuario.jpg" class="img-fluid radius-image" alt="Inicio del usuario con sus solicitudes abiertas">
        </div>
      </div>
      <!-- //row-->
      <!-- /row-->
      <div class="content-photo-grids row">
        <div class="photo-6-inf-left col-lg-6 pr-lg-4">
          <img src="assets/images/app-bandeja.jpg" class="img-fluid radius-image" alt="Bandeja de tiquetes de soporte técnico">
        </div>
        <div class="photo-6-inf-right col-lg-6 text-left pl-lg-5 mt-lg-0 mt-4">
          <h6 class="sub-title">03</h6>
          <h3 class="hny-title">Una bandeja hecha para soporte</h3>
          <p class="mt-3 mb-3">El técnico ve los tiquetes sin asignar, los suyos y todos los demás, ordenados por lo que vence primero. Desde el panel lateral toma el tiquete, conversa y registra la solución.</p>
          <ul class="naia-lista"><li><span class="fa fa-check"></span>Tiempo restante de cada tiquete</li><li><span class="fa fa-check"></span>Cambiar prioridad, categoría o ubicación</li><li><span class="fa fa-check"></span>Reasignar viendo la carga de cada técnico</li></ul>
        </div>
      </div>
      <!-- //row-->
      <!-- /row-->
      <div class="content-photo-grids row">
        <div class="photo-6-inf-right col-lg-6 text-left pr-lg-5 mt-lg-0 mt-4 two-order">
          <h6 class="sub-title">04</h6>
          <h3 class="hny-title">Administración y auditoría</h3>
          <p class="mt-3 mb-3">La jefatura de TI administra los usuarios y los catálogos de su universidad: carreras, departamentos, equipos de soporte, ubicaciones y categorías. Todo queda en la auditoría.</p>
          <ul class="naia-lista"><li><span class="fa fa-check"></span>Activar y desactivar sin borrar datos</li><li><span class="fa fa-check"></span>Ver quién pertenece a cada carrera o equipo</li><li><span class="fa fa-check"></span>Auditoría con filtros por fecha y sección</li></ul>
        </div>
        <div class="photo-6-inf-left col-lg-6 pr-lg-4 one-order">
          <img src="assets/images/app-admin.jpg" class="img-fluid radius-image" alt="Panel de administración de Naia con la lista de carreras">
        </div>
      </div>
      <!-- //row-->
    </div>
  </div>
</section>
<!-- /services-grids-->
<!-- flujo de estados -->
<section class="w3l-features py-5" id="estados">
  <div class="container py-lg-5 py-md-4">
    <div class="heading text-center mx-auto mb-5">
      <h6 class="sub-title">Ciclo del tiquete</h6>
      <h3 class="hny-title">Siempre se sabe en qué va</h3>
    </div>
    <div class="grids-area-hny main-cont-wthree-fea row">
      <div class="col-lg-4 col-sm-6 grids-feature">
        <div class="area-box">
          <div class="icon">
            <span class="fa fa-inbox"></span>
          </div>
          <h4><span class="title-head">1. Nuevo y asignado</span></h4>
          <p>El tiquete entra a la bandeja de soporte. Un técnico lo toma o la jefatura lo asigna a alguien de su equipo.</p>
        </div>
      </div>
      <div class="col-lg-4 col-sm-6 grids-feature">
        <div class="area-box">
          <div class="icon">
            <span class="fa fa-wrench"></span>
          </div>
          <h4><span class="title-head">2. En progreso o en espera</span></h4>
          <p>El técnico trabaja en él. Si necesita algo del usuario lo pone en espera, y vuelve a progreso cuando el usuario responde.</p>
        </div>
      </div>
      <div class="col-lg-4 col-sm-6 grids-feature">
        <div class="area-box">
          <div class="icon">
            <span class="fa fa-flag-checkered"></span>
          </div>
          <h4><span class="title-head">3. Resuelto y cerrado</span></h4>
          <p>El técnico registra la solución. El usuario confirma y el tiquete se cierra, o lo reabre explicando qué falta.</p>
        </div>
      </div>
    </div>
  </div>
</section>
<!-- //flujo de estados -->
<!-- //services-->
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
