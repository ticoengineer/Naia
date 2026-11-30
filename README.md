# Naia
---

## 📌 Descripción

**Naia** es una aplicación web, ofrecida bajo el modelo *SaaS*, que permite a las universidades centralizar el registro, la asignación, el seguimiento y el cierre de las solicitudes de soporte técnico de sus estudiantes y profesores.

Hoy en día muchos reportes (computadoras, Internet, proyectores, laboratorios o sistemas académicos) llegan por WhatsApp, correo o en persona, sin un registro central, por lo que se pierden y no se les puede dar seguimiento. Naia resuelve esto con un único canal oficial donde cada solicitud tiene un número único, un responsable y un historial auditable.

## 🎯 Objetivo principal

Desarrollar una plataforma web de gestión de tiquetes de soporte técnico, bajo el modelo SaaS, que permita a cada universidad gestionar sus solicitudes en un espacio independiente, con roles diferenciados, catálogos configurables y trazabilidad completa, sin necesidad de instalar ni mantener infraestructura propia.

## 👥 Roles del sistema

| Rol | Quién es | Qué puede hacer |
| --- | --- | --- |
| **Estudiante / Profesor** | Usuario final | Crear tiquetes, adjuntar evidencia, consultar sus tiquetes, comentar y cerrar o reabrir sus tiquetes resueltos. |
| **Soporte técnico** | Técnico de TI | Consultar y filtrar tiquetes, asignar responsables, cambiar prioridad, categoría y estado, comentar y registrar la solución. |
| **Administrativo** | Jefatura de TI | Todo lo de Soporte técnico, además de administrar usuarios, catálogos y configuración, y consultar la auditoría. |

## ✨ Módulos principales

- **Inicio de sesión y registro** de usuarios con correo institucional.
- **Panel general (dashboard)** con indicadores de tiquetes abiertos, en progreso, resueltos y tiempos de resolución.
- **Mantenimiento de tiquetes**: creación, asignación, cambio de estado, comentarios, adjuntos y registro de la solución.
- **Configuración y catálogos**: categorías, prioridades, estados, departamentos, edificios y equipos de soporte.
- **Auditoría**: bitácora inmutable de las acciones realizadas en el sistema.

### Flujo de estados de un tiquete

```
Nuevo → Asignado → En progreso → Resuelto → Cerrado
                       ↕                ↓
                   En espera      (Reabierto → En progreso)
```

## 🛠️ Tecnologías

| Capa | Tecnología |
| --- | --- |
| Frontend | HTML5, CSS3, JavaScript |
| Backend | C# · ASP.NET |
| Base de datos | Microsoft SQL Server |
| IDE | Visual Studio |
| Control de versiones | Git + GitHub |

## 🎨 Identidad visual

| Color | Hex | Uso |
| --- | --- | --- |
| Charcoal Blue | `#383F51` | Barra lateral, textos principales |
| Dusk Blue | `#3C4F76` | Botones primarios, enlaces |
| Lavender | `#DDDBF1` | Fondos suaves, estados activos |
| Pale Oak | `#D1BEB0` | Acentos, indicadores |
| Lilac Ash | `#AB9F9D` | Acentos secundarios |

Tipografía: **Inter**. Los recursos de marca (logos, íconos y `naia-brand.css`) están en `docs/assets/`.

## 📁 Estructura del repositorio

```
naia/
├── src/                # Solución de Visual Studio (ASP.NET + C#)
├── database/           # Scripts SQL: creación de tablas, procedimientos y datos de prueba
├── docs/               # Documentación, prototipos, infografía y recursos de marca
│   └── assets/
└── README.md
```

## 🚀 Cómo ejecutar el proyecto

1. Clonar el repositorio:
   ```bash
   git clone https://github.com/<usuario>/naia.git
   ```
2. Abrir SQL Server Management Studio y ejecutar los scripts de la carpeta `database/` en orden.
3. Abrir la solución de `src/` en Visual Studio.
4. Actualizar la cadena de conexión en `Web.config` con el nombre de su servidor SQL.
5. Ejecutar el proyecto (F5).

## 🗄️ Procedimientos almacenados: códigos de retorno

Toda la validación y la auditoría de las operaciones de escritura viven en los procedimientos (`storedProcedures_Script.sql`).
Los SP de escritura devuelven **un solo número** (`ExecuteScalar` en C#). La capa de negocio lo pasa tal cual y el
WebMethod lo traduce al formato `"codigo<SPLITER>mensaje"` que muestra la pantalla.

| Código | Significado | Se muestra al usuario como |
|---|---|---|
| `> 0` | Éxito. Es el Id del registro creado o modificado | Mensaje de éxito de cada operación |
| `0` | Error inesperado (cayó en el `CATCH`; el detalle técnico queda en Auditoría) | "Ocurrio un error inesperado." |
| `-1` | Duplicado. En Usuarios significa **solo correo duplicado** | "Ya existe un usuario con ese correo." |
| `-2` | El registro no existe (o no es de esta universidad) | "El usuario no fue encontrado." |
| `-3` | Sin permisos para esa acción | "No tienes permisos para …" |
| `-4` | Dato inválido o vacío (el motivo exacto queda en Auditoría) | "Hay campos obligatorios vacios o datos invalidos." |
| `-5` | Se alcanzó el límite de usuarios del plan (al crear y al reactivar) | "Se alcanzo el limite de usuarios del plan." |
| `-6` | Regla del negocio. En Usuarios: el usuario **ya estaba desactivado** | "El usuario ya esta desactivado." |
| `-7` | [Usuarios] El correo no pertenece al dominio de la universidad | "El correo debe pertenecer al dominio de la universidad." |
| `-8` | [Usuarios] Identificación duplicada (mismo tipo y número en la universidad) | "Ya existe un usuario con esa identificacion." |
| `-9` | [Usuarios] Único administrador activo: no se le puede desactivar ni quitar el rol | "No se puede desactivar … al unico administrador activo." |
| `-10` | [Usuarios] Propia cuenta: no se puede desactivar ni cambiar el propio rol | "No puedes … tu propia cuenta." |
| `-11` | [Usuarios] Carné / N.º de empleado duplicado dentro de la universidad | "Ya existe un usuario con ese carne o numero de empleado." |
| `-12` | [Usuarios] No existe un departamento «Administración General» activo en la universidad | "No existe un departamento Administración General activo en esta institución. Debe crearse o activarse antes de registrar o actualizar un usuario administrador." |

**Orden de las validaciones de usuarios** (el SP se detiene en la primera que falla, por eso un solo intento muestra un solo error):

- `SP_INSERTA_USUARIOS`: permisos (`-3`) → datos vacíos, rol y tipo de identificación (`-4`) → departamento de Administrativo (`-12`) → combinación rol/carrera/departamento/equipo (`-4`) → dominio del correo (`-7`) → carrera, departamento y equipo válidos (`-4`) → correo (`-1`) → identificación (`-8`) → carné / N.º de empleado (`-11`) → límite del plan (`-5`).
- `SP_ACTUALIZA_USUARIOS`: igual hasta el carné (`-11`) y después único administrador activo (`-9`) → propia cuenta (`-10`) → límite del plan (`-5`, solo al reactivar).
- `SP_ELIMINA_USUARIOS` (desactiva, no borra): permisos (`-3`) → ya desactivado (`-6`) → único administrador activo (`-9`) → propia cuenta (`-10`). El `-9` va antes que el `-10`: si el único administrador intenta desactivarse, el mensaje correcto es el del último administrador.

**Regla del rol Administrativo (`RolId = 4`).** Todo Administrativo pertenece al departamento «Administración General» de **su** universidad (el que crea `SP_INSERTA_INSTITUCIONES` al registrarla). Los SP **ignoran** el `DepartamentoId` que reciben para ese rol y lo asignan ellos, de modo que la regla no se puede evadir enviando la petición a mano. La pantalla solo lo muestra: selecciona ese departamento y deshabilita el combo.

**Pruebas.** `database/…/SP Testing/testingSPs.sql` ejecuta cada SP y verifica el código esperado. Cada corrida crea una universidad nueva con un dominio único, así que no toca los datos existentes (la auditoría sí conserva las filas de la corrida, porque es inmutable).


## 🌿 Forma de trabajo en equipo

- La rama `main` siempre debe estar estable; nadie hace push directo a `main`.
- Cada integrante trabaja en su propia rama a partir de `develop`:
  - `feature/nombre-funcionalidad` para funcionalidades nuevas (ej. `feature/login`).
  - `fix/descripcion` para correcciones.
- Los cambios se integran a `develop` mediante **Pull Request**, revisado por al menos un compañero.
- Mensajes de commit cortos y en español, en presente: `Agrega validación de correo en registro`.
- Antes de empezar a trabajar: `git pull origin develop`.

## 👨‍💻 Equipo

| Integrante | Rol en el proyecto |
| --- | --- |
| Ian Quesada | |
| Jostin Solano | |
| Genesis Benavides | |
| Anthony Valverde | |
| Steven Casco | |

## 📄 Estado

🚧 En desarrollo: fase de conceptualización y prototipos.
