<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="contact.aspx.cs" Inherits="WEB_Naia.contact" %>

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
  <title>Naia | Contacto</title>
  <meta name="description" content="Contacta al equipo de Naia.">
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
                  <li class="nav-item">
                      <a class="nav-link" href="services.aspx">Funciones</a>
                  </li>
                  <li class="nav-item">
                      <a class="nav-link" href="index.aspx#precios">Precios</a>
                  </li>
                  <li class="nav-item active">
                      <a class="nav-link" href="contact.aspx">Contacto <span class="sr-only">(actual)</span></a>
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
          <h2 class="title">Contacto</h2>
          <ul class="breadcrumbs-custom-path mt-2">
              <li><a href="index.aspx">Inicio</a></li>
              <li class="active"><span class="fa fa-arrow-right mx-2" aria-hidden="true"></span> Contacto </li>
          </ul>
      </div>
  </div>
</section>
<!-- //about breadcrumb -->
<section class="w3l-contact-1 pt-5" id="contact">
  <div class="contacts-9 pt-lg-4">
      <h5 class="sub-title text-center mb-2">Contacto</h5>
      <h3 class="hny-title text-center mb-3">Hablemos de tu universidad</h3>
      <p class="naia-precios-nota text-center mb-5">¿Quieres una demostración, tienes dudas sobre los planes o ya usas Naia y necesitas ayuda? Escríbenos.</p>
      <div class="container pb-lg-4">
          <div class="d-grid contact-viewhny">
              <div class="map-content-9 mt-lg-0 mt-md-4 mt-2">
                  <!-- Abre el correo del visitante con el mensaje listo (el sitio no tiene servidor de correo) -->
                  <form id="frmContacto" action="#" method="post">
                      <div class="twice-two">
                          <input type="text" class="form-control" name="nombre" id="txtNombre" placeholder="Nombre"
                              required="">
                          <input type="email" class="form-control" name="correo" id="txtCorreo" placeholder="Correo"
                              required="">
                      </div>
                      <div class="twice-two">
                          <input type="text" class="form-control" name="universidad" id="txtUniversidad"
                              placeholder="Universidad">
                          <select class="form-control" name="asunto" id="cboAsunto" required="">
                              <option value="">¿Sobre qué nos escribes?</option>
                              <option>Quiero una demostración</option>
                              <option>Dudas sobre los planes</option>
                              <option>Ya uso Naia y necesito ayuda</option>
                              <option>Otro tema</option>
                          </select>
                      </div>
                      <textarea name="mensaje" class="form-control" id="txtMensaje" placeholder="Mensaje"
                          required=""></textarea>
                      <button type="submit" class="btn btn-style btn-primary mt-4">Enviar mensaje</button>
                      <p class="naia-form-aviso mt-3" id="lblAviso" hidden>Abrimos tu aplicación de correo con el mensaje listo. Solo dale enviar.</p>
                  </form>
              </div>
              <div class="cont-detailshnyf mt-lg-0 mt-4">
                <div class="cont-tophny">
                  <div class="cont-left text-center">
                      <span class="fa fa-map-marker"></span>
                  </div>
                  <div class="cont-right">
                      <h6>Ubicación</h6>
                      <p>San José, Costa Rica</p>
                  </div>
              </div>
                <div class="cont-tophny margin-up">
                    <div class="cont-left text-center">
                        <span class="fa fa-clock-o"></span>
                    </div>
                    <div class="cont-right">
                        <h6>Horario de atención</h6>
                        <p>Lunes a viernes</p>
                        <p>8:00 a. m. a 5:00 p. m.</p>
                    </div>
                </div>
                <div class="cont-tophny margin-up">
                    <div class="cont-left text-center">
                        <span class="fa fa-envelope-o"></span>
                    </div>
                    <div class="cont-right">
                        <h6>Correo</h6>
                        <p><a href="mailto:contacto@naia.cr" class="mail">contacto@naia.cr</a></p>
                    </div>
                </div>
                <div class="cont-tophny margin-up">
                    <div class="cont-left text-center">
                        <span class="fa fa-sign-in"></span>
                    </div>
                    <div class="cont-right">
                        <h6>¿Ya usas Naia?</h6>
                        <p><a href="<%= System.Configuration.ConfigurationManager.AppSettings["URL_APP_NAIA"] %>Login/frmLogin.aspx">Inicia sesión</a> y reporta el problema desde la aplicación.</p>
                    </div>
                </div>
            </div>
          </div>
      </div>
      <div class="map-iframe mt-5">
          <iframe
              src="https://maps.google.com/maps?q=San%20Jos%C3%A9%2C%20Costa%20Rica&z=12&output=embed"
              title="Mapa de San José, Costa Rica" loading="lazy"
              frameborder="0" style="border: 0px; pointer-events: none;"
              allowfullscreen=""></iframe>
      </div>
  </div>
</section>
<!-- /contact1 -->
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
                <p><strong>Correo</strong> : <a href="mailto:contacto@naia.cr">contacto@naia.cr</a></p>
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
                  <a href="mailto:contacto@naia.cr" title="Escríbenos">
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
  <!-- formulario de contacto: arma el correo y lo abre en la aplicación del visitante -->
  <script>
    $("#frmContacto").on("submit", function (e) {
      e.preventDefault();
      var asunto = $("#cboAsunto").val() + ($("#txtUniversidad").val() ? " · " + $("#txtUniversidad").val() : "");
      var cuerpo = $("#txtMensaje").val() + "\n\n" + $("#txtNombre").val() + "\n" + $("#txtCorreo").val();
      window.location.href = "mailto:contacto@naia.cr?subject=" + encodeURIComponent(asunto) + "&body=" + encodeURIComponent(cuerpo);
      $("#lblAviso").prop("hidden", false);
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
