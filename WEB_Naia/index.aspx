<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="index.aspx.cs" Inherits="WEB_Naia.index" %>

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
  <title>Naia | Mesa de ayuda para universidades</title>
  <meta name="description" content="Naia centraliza el registro, la asignación, el seguimiento y el cierre de las solicitudes de soporte técnico de una universidad.">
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
                  <li class="nav-item active">
                      <a class="nav-link" href="index.aspx">Inicio <span class="sr-only">(actual)</span></a>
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
  <!-- main-slider -->
  <section class="w3l-main-slider" id="home">
    <div class="companies20-content">
      <div class="owl-one owl-carousel owl-theme">
        <div class="item">
          <li>
            <div class="slider-info banner-view  bg bg2">
              <div class="banner-info">
                <div class="container">
                  <div class="banner-info-bg text-left">
                    <h4 class="">Mesa de ayuda para universidades</h4>
                    <h5>Naia</h5>
                    <p>Cada reporte con un número, un responsable y un historial.</p>
                    <a class="btn btn-style btn-white mt-sm-5 mt-4 mr-2" href="about.aspx">Conocer más</a>
                    <a class="btn btn-style border-btn mt-sm-5 mt-4" href="<%= System.Configuration.ConfigurationManager.AppSettings["URL_APP_NAIA"] %>RegistroInstitucion/frmRegistroInstitucion.aspx">Registrar mi universidad</a>
                  </div>
                </div>
              </div>
            </div>
          </li>
        </div>
        <div class="item">
          <li>
            <div class="slider-info banner-view banner-top1 bg bg2">
              <div class="banner-info">
                <div class="container">
                  <div class="banner-info-bg ml-lg-auto">
                    <h4 class="">Para estudiantes y profesores</h4>
                    <h5>Reporta</h5>
                    <p>Cuenta qué pasa con tus palabras y sigue cada avance.</p>
                    <a class="btn btn-style btn-white mt-sm-5 mt-4 mr-2" href="services.aspx">Ver funciones</a>
                    <a class="btn btn-style border-btn mt-sm-5 mt-4" href="<%= System.Configuration.ConfigurationManager.AppSettings["URL_APP_NAIA"] %>Login/frmLogin.aspx">Iniciar sesión</a>
                  </div>
                </div>
              </div>
            </div>
          </li>
        </div>
        <div class="item">
          <li>
            <div class="slider-info banner-view banner-top2 bg bg2">
              <div class="banner-info">
                <div class="container">
                  <div class="banner-info-bg text-left">
                    <h4 class="">Para el equipo de TI</h4>
                    <h5>Resuelve</h5>
                    <p>Bandeja con prioridades, tiempos de atención y conversación.</p>
                    <a class="btn btn-style btn-white mt-sm-5 mt-4 mr-2" href="services.aspx">Ver funciones</a>
                    <a class="btn btn-style border-btn mt-sm-5 mt-4" href="#precios">Ver precios</a>
                  </div>
                </div>
              </div>
            </div>
          </li>
        </div>
        <div class="item">
          <li>
            <div class="slider-info banner-view banner-top3 bg bg2">
              <div class="banner-info">
                <div class="container">
                  <div class="banner-info-bg ml-lg-auto">
                    <h4 class="">Para la jefatura de TI</h4>
                    <h5>Administra</h5>
                    <p>Usuarios, catálogos y una auditoría de cada acción.</p>
                    <a class="btn btn-style btn-white mt-sm-5 mt-4 mr-2" href="services.aspx">Ver funciones</a>
                    <a class="btn btn-style border-btn mt-sm-5 mt-4" href="contact.aspx">Contáctanos</a>
                  </div>
                </div>
              </div>
            </div>
          </li>
        </div>
      </div>
    </div>
  </section>
  <!-- /main-slider -->
  <!--/grids-->
  <section class="w3l-grids-3 py-5" id="informacion">
    <div class="container py-md-5 py-3">
      <div class="bottom-ab-grids align-items-center">
        <div class="bottom-ab-left">
          <h6 class="sub-title">¿Qué es Naia?</h6>
          <h3 class="hny-title">Un solo canal oficial para el soporte técnico de tu universidad.</h3>
          <p class="my-3">Hoy muchos reportes de computadoras, Internet, proyectores, laboratorios o sistemas académicos
            llegan por WhatsApp, por correo o en persona. Sin un registro central se pierden y nadie sabe en qué quedaron.
            Naia es una aplicación web, ofrecida como servicio (SaaS), donde estudiantes y profesores reportan el problema,
            el equipo de TI lo atiende y la universidad tiene el historial completo, sin instalar ni mantener servidores.</p>
            <a href="about.aspx" class="read">Conoce nuestra historia</a>
        </div>
      </div>
    </div>
  </section>
  <!--//grids-->
  <!--/features-->
<!-- /bottom-grids-->
<section class="w3l-features py-5" id="beneficios">
  <div class="container py-lg-5 py-md-4">
    <div class="heading text-center mx-auto mb-5">
      <h6 class="sub-title">Beneficios</h6>
      <h3 class="hny-title">Todo el soporte, ordenado</h3>
    </div>
    <div class="grids-area-hny main-cont-wthree-fea row">
      <div class="col-lg-4 col-sm-6 grids-feature">
        <div class="area-box">
          <div class="icon">
            <span class="fa fa-hashtag"></span>
          </div>
          <h4><span class="title-head">Un número para cada reporte</span></h4>
          <p>Cada solicitud recibe su número (por ejemplo, INC0010231) para darle seguimiento de principio a fin.</p>
        </div>
      </div>
      <div class="col-lg-4 col-sm-6 grids-feature">
        <div class="area-box">
          <div class="icon">
            <span class="fa fa-clock-o"></span>
          </div>
          <h4><span class="title-head">Tiempos de atención</span></h4>
          <p>Según la prioridad hay un plazo para resolver: 2 horas una crítica y hasta 24 horas una baja. Naia avisa antes de que venza.</p>
        </div>
      </div>
      <div class="col-lg-4 col-sm-6 grids-feature">
        <div class="area-box">
          <div class="icon">
            <span class="fa fa-comments"></span>
          </div>
          <h4><span class="title-head">Conversación en el tiquete</span></h4>
          <p>El técnico y el usuario hablan dentro de la solicitud. Si el tiquete estaba en espera y el usuario responde, vuelve solo a "En progreso".</p>
        </div>
      </div>
      <div class="col-lg-4 col-sm-6 grids-feature">
        <div class="area-box">
          <div class="icon">
            <span class="fa fa-check-circle"></span>
          </div>
          <h4><span class="title-head">El usuario confirma</span></h4>
          <p>Cuando soporte lo marca como resuelto, el usuario ve la solución y confirma o lo reabre explicando por qué.</p>
        </div>
      </div>
      <div class="col-lg-4 col-sm-6 grids-feature">
        <div class="area-box">
          <div class="icon">
            <span class="fa fa-shield"></span>
          </div>
          <h4><span class="title-head">Auditoría completa</span></h4>
          <p>Cada acción queda registrada: quién, qué, cuándo y desde dónde, incluso los intentos fallidos. Nadie la puede editar ni borrar.</p>
        </div>
      </div>
      <div class="col-lg-4 col-sm-6 grids-feature">
        <div class="area-box">
          <div class="icon">
            <span class="fa fa-university"></span>
          </div>
          <h4><span class="title-head">Un espacio por universidad</span></h4>
          <p>Cada universidad tiene sus propios usuarios, catálogos y tiquetes, separados de las demás.</p>
        </div>
      </div>
    </div>
  </div>
</section>
<!-- //bottom-grids-->
  <!--//features-->
  <!--/services-->
  <section class="w3l-services1">
    <div id="content-with-photo4-block" class="py-5">
      <div class="container py-md-5 py-3">
        <div class="cwp4-two row">
          <div class="cwp4-image col-lg-6 pr-lg-5 mb-lg-0 mb-5">
            <img src="assets/images/app-detalle.jpg" class="img-curve img-fluid" alt="Detalle de un tiquete en la vista de soporte de Naia" />
          </div>
          <div class="cwp4-text col-lg-6">
            <h6 class="sub-title">¿Por qué Naia?</h6>
            <h3 class="hny-title">Pensado para cómo funciona un campus</h3>
            <p>Naia sabe que un problema puede estar en un aula, en un laboratorio o en una plataforma en línea, y que
              no todos los usuarios conocen de tecnología. Por eso el reporte se hace con palabras sencillas y el equipo
              de TI recibe todo lo que necesita para resolverlo.
            </p>

            <ul class="cont-4">
              <li><span class="fa fa-check"></span>Sin instalar servidores</li>
              <li><span class="fa fa-check"></span>Correo institucional</li>
              <li><span class="fa fa-check"></span>Roles diferenciados</li>
              <li><span class="fa fa-check"></span>Ubicaciones del campus</li>
              <li><span class="fa fa-check"></span>Historial de estados</li>
              <li><span class="fa fa-check"></span>Catálogos a la medida</li>
            </ul>
          </div>

        </div>
      </div>
    </div>
  </section>
  <!--//services-->
  <!-- stats -->
  <section class="w3l-stats py-5" id="stats">
    <div class="Destinations-inner container py-lg-5 py-3">
      <div class="row stats-con pb-lg-3">
        <div class="col-lg-3 col-6 stats_info counter_grid">
          <p class="counter">4</p>
          <h4>Roles con permisos propios</h4>
        </div>
        <div class="col-lg-3 col-6 stats_info counter_grid1">
          <p class="counter">7</p>
          <h4>Estados de un tiquete</h4>
        </div>
        <div class="col-lg-3 col-6 stats_info counter_grid mt-lg-0 mt-5">
          <p class="counter">4</p>
          <h4>Niveles de prioridad</h4>
        </div>
        <div class="col-lg-3 col-6 stats_info counter_grid2 mt-lg-0 mt-5">
          <p class="counter">100</p>
          <h4>% de las acciones auditadas</h4>
        </div>
      </div>
    </div>
  </section>
  <!-- //stats -->
  <!-- Packages plans -->
<section class="w3l-pricing-7-main py-5" id="precios">
  <div class="pricing-7-sec pt-lg-4 pt-md-3 pb-lg-5 pb-md-4">
      <div class="container pricing-grid">
          <div class="heading text-center mx-auto">
            <h6 class="sub-title">Precios</h6>
              <h3 class="hny-title mb-3">Un plan para cada tamaño de universidad</h3>
              <p class="naia-precios-nota mb-5">Todos los planes incluyen todas las funciones. Solo cambia la cantidad de usuarios activos.</p>
          </div>
          <div class="pricing-sec-7">
              <!-- Packages grid 1 -->
              <div class="pricing-gd-left pric-7-1">
                  <div class="w3l-pricing-7">
                      <div class="w3l-pricing-7-top">
                          <h6 class="one-light">Básico</h6>
                          <h4><label>$</label>149<span>/mes</span></h4>
                          <p class="naia-plan-usuarios">Hasta 500 usuarios</p>
                      </div>
                      <div class="w3l-pricing-7-bottom">
                          <div class="w3l-pricing-7-bottom-bottom">
                              <ul class="links">
                                  <li><p class="lists">Tiquetes ilimitados</p></li>
                                  <li><p class="lists">Los 4 roles del sistema</p></li>
                                  <li><p class="lists">Tiempos de atención (SLA)</p></li>
                                  <li><p class="lists">Catálogos a la medida</p></li>
                                  <li><p class="lists">Auditoría completa</p></li>
                              </ul>
                          </div>
                          <div class="buy-button">
                              <a class="btn btn-style btn-primary" href="<%= System.Configuration.ConfigurationManager.AppSettings["URL_APP_NAIA"] %>RegistroInstitucion/frmRegistroInstitucion.aspx">Empezar</a>
                          </div>
                      </div>
                  </div>
              </div>
              <!-- //Packages grid 1 -->
              <!-- Packages grid 2 -->
              <div class="pricing-gd-left pric-7 active">
                  <div class="w3l-pricing-7">
                      <div class="w3l-pricing-7-top">
                          <h5>Recomendado</h5>
                          <h6>Profesional</h6>
                          <h4><label>$</label>399<span>/mes</span></h4>
                          <p class="naia-plan-usuarios">Hasta 3 000 usuarios</p>
                      </div>
                      <div class="w3l-pricing-7-bottom">
                          <div class="w3l-pricing-7-bottom-bottom">
                              <ul class="links">
                                  <li><p class="lists">Tiquetes ilimitados</p></li>
                                  <li><p class="lists">Los 4 roles del sistema</p></li>
                                  <li><p class="lists">Tiempos de atención (SLA)</p></li>
                                  <li><p class="lists">Catálogos a la medida</p></li>
                                  <li><p class="lists">Auditoría completa</p></li>
                              </ul>
                          </div>
                          <div class="buy-button">
                              <a class="btn btn-style btn-primary" href="<%= System.Configuration.ConfigurationManager.AppSettings["URL_APP_NAIA"] %>RegistroInstitucion/frmRegistroInstitucion.aspx">Empezar</a>
                          </div>
                      </div>
                  </div>
              </div>
              <!-- //Packages grid 2 -->
              <!-- Packages grid 3 -->
              <div class="pricing-gd-left pric-7-2">
                  <div class="w3l-pricing-7">
                      <div class="w3l-pricing-7-top">
                          <h6 class="one-light">Institucional</h6>
                          <h4><label>$</label>899<span>/mes</span></h4>
                          <p class="naia-plan-usuarios">Usuarios ilimitados</p>
                      </div>
                      <div class="w3l-pricing-7-bottom">
                          <div class="w3l-pricing-7-bottom-bottom">
                              <ul class="links">
                                  <li><p class="lists">Tiquetes ilimitados</p></li>
                                  <li><p class="lists">Los 4 roles del sistema</p></li>
                                  <li><p class="lists">Tiempos de atención (SLA)</p></li>
                                  <li><p class="lists">Catálogos a la medida</p></li>
                                  <li><p class="lists">Auditoría completa</p></li>
                              </ul>
                          </div>
                          <div class="buy-button">
                              <a class="btn btn-style btn-primary" href="<%= System.Configuration.ConfigurationManager.AppSettings["URL_APP_NAIA"] %>RegistroInstitucion/frmRegistroInstitucion.aspx">Empezar</a>
                          </div>
                      </div>
                  </div>
              </div>
              <!-- Packages grid 3 -->
          </div>
          <p class="naia-precios-nota text-center mt-5">Precios en dólares estadounidenses. Si la universidad crece, puede cambiar de plan desde la configuración.</p>
      </div>
  </div>
</section>
<!-- //Packages plans -->
<!-- vista de la aplicación -->
<section class="w3l-index5" id="vista">
  <div class="new-block py-5">
      <div class="container py-lg-5">
          <div class="middle-section text-center">
              <div class="section-width">
                <h6 class="sub-title text-center">Así se ve Naia</h6>
                  <h3 class="hny-title">Una bandeja clara para el equipo de soporte.</h3>
                  <p class="mt-3">Los tiquetes sin asignar, los propios y los que están por vencer, a un clic.
                    Cada fila muestra la prioridad, el estado y cuánto tiempo queda para resolverlo.</p>
              </div>
              <div class="history-info mt-5">
                  <div class="position-relative">
                      <img src="assets/images/app-vista-general.jpg" class="img-fluid radius-image"
                          alt="Bandeja de tiquetes de la vista de soporte técnico de Naia">
                  </div>
              </div>
          </div>
      </div>
  </div>
</section>
<!-- //vista de la aplicación -->
<!-- roles -->
<section class="w3l-clients" id="roles">
  <!-- /grids -->
  <div class="cusrtomer-layout py-5">
      <div class="container py-lg-4 py-md-3 pb-lg-0">
          <div class="heading text-center mx-auto">
              <h6 class="sub-title text-center">Roles</h6>
              <h3 class="hny-title mb-md-5 mb-4">Cada persona ve lo que necesita</h3>
          </div>
          <!-- /grids -->
          <div class="testimonial-width">
              <div id="owl-demo1" class="owl-two owl-carousel owl-theme">
                  <div class="item">
                      <div class="testimonial-content">
                          <div class="testimonial">
                              <blockquote>
                                  <q>Reporta un problema con sus propias palabras, ve en qué estado está, conversa con el técnico y confirma cuando quedó resuelto.</q>
                              </blockquote>
                              <div class="testi-des">
                                  <div class="test-img"><img src="assets/images/rol-estudiante.png" class="img-fluid" alt="">
                                  </div>
                                  <div class="peopl align-self">
                                      <h3>Estudiante</h3>
                                      <p class="indentity">Usuario final</p>
                                  </div>
                              </div>
                          </div>
                      </div>
                  </div>
                  <div class="item">
                      <div class="testimonial-content">
                          <div class="testimonial">
                              <blockquote>
                                  <q>Reporta fallas del aula, del laboratorio o de las plataformas del curso, y da seguimiento a cada solicitud desde su inicio.</q>
                              </blockquote>
                              <div class="testi-des">
                                  <div class="test-img"><img src="assets/images/rol-profesor.png" class="img-fluid" alt="">
                                  </div>
                                  <div class="peopl align-self">
                                      <h3>Profesor</h3>
                                      <p class="indentity">Usuario final</p>
                                  </div>
                              </div>
                          </div>
                      </div>
                  </div>
                  <div class="item">
                      <div class="testimonial-content">
                          <div class="testimonial">
                              <blockquote>
                                  <q>Toma tiquetes, cambia la prioridad, la categoría o la ubicación, conversa con el usuario y registra la solución.</q>
                              </blockquote>
                              <div class="testi-des">
                                  <div class="test-img"><img src="assets/images/rol-soporte.png" class="img-fluid" alt="">
                                  </div>
                                  <div class="peopl align-self">
                                      <h3>Soporte técnico</h3>
                                      <p class="indentity">Equipo de TI</p>
                                  </div>
                              </div>
                          </div>
                      </div>
                  </div>
                  <div class="item">
                      <div class="testimonial-content">
                          <div class="testimonial">
                              <blockquote>
                                  <q>Todo lo de soporte, además de administrar usuarios, carreras, departamentos, equipos, ubicaciones y categorías, y consultar la auditoría.</q>
                              </blockquote>
                              <div class="testi-des">
                                  <div class="test-img"><img src="assets/images/rol-admin.png" class="img-fluid" alt="">
                                  </div>
                                  <div class="peopl align-self">
                                      <h3>Administrativo</h3>
                                      <p class="indentity">Jefatura de TI</p>
                                  </div>
                              </div>
                          </div>
                      </div>
                  </div>
              </div>
          </div>
      </div>
      <!-- /grids -->
  </div>
  <!-- //grids -->
</section>
<!-- //roles -->
  <!--/w3l-bottom-->
  <section class="w3l-bottom py-5">
    <div class="container py-md-4 py-3 text-center">
      <div class="row my-lg-4 mt-4">
        <div class="col-lg-9 col-md-10 mx-auto">
          <div class="subscribe mx-auto">
            <div class="header-section text-center mx-auto">
              <h3 class="hny-title">¿Tu universidad quiere usar Naia?</h3>
              <p class="my-3">Registra la universidad con su dominio de correo y crea la cuenta del primer administrador.
                Desde ahí se configuran los catálogos y se invita al resto del equipo.</p>
            </div>
            <div class="naia-cta mt-5">
              <a class="btn btn-style btn-primary" href="<%= System.Configuration.ConfigurationManager.AppSettings["URL_APP_NAIA"] %>RegistroInstitucion/frmRegistroInstitucion.aspx">Registrar mi universidad</a>
              <a class="btn btn-style naia-btn-borde" href="contact.aspx">Hablar con nosotros</a>
            </div>
          </div>
        </div>
      </div>
    </div>
  </section>
  <!--//w3l-bottom-->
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
  <script src="assets/js/owl.carousel.js"></script>
  <!-- script for banner slider-->
  <script>
    $(document).ready(function () {
      $('.owl-one').owlCarousel({
        loop: true,
        margin: 0,
        nav: false,
        responsiveClass: true,
        autoplay: true,
        autoplayTimeout: 5000,
        autoplaySpeed: 1000,
        autoplayHoverPause: false,
        responsive: {
          0: { items: 1, nav: false },
          480: { items: 1, nav: false },
          667: { items: 1, nav: true },
          1000: { items: 1, nav: true }
        }
      })
    })
  </script>
  <!-- //script -->
  <!-- script for roles carousel slider -->
<script>
  $(document).ready(function () {
    $("#owl-demo1").owlCarousel({
      loop: true,
      margin: 20,
      nav: false,
      responsiveClass: true,
      responsive: {
        0: { items: 1, nav: false },
        736: { items: 1, nav: false },
        1000: { items: 2, nav: false, loop: false }
      }
    })
  })
</script>
<!-- //script for roles carousel slider -->
  <!-- stats number counter-->
  <script src="assets/js/jquery.waypoints.min.js"></script>
  <script src="assets/js/jquery.countup.js"></script>
  <script>
$('.counter').countUp();
</script>
  <!-- //stats number counter -->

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
