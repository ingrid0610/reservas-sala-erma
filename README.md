# ERMA — Sistema de Reservas de Espacios

Aplicación web desarrollada como proyecto académico para gestionar reservas de espacios de una institución. Permite registrar docentes y estudiantes, consultar las reservas en un calendario y crear o cancelar reservas.

## Tecnologías

- Java (el proyecto está configurado para compilar con Java 8).
- JSP y JDBC.
- MySQL.
- Apache Tomcat.
- Apache NetBeans.
- HTML y CSS.
- FullCalendar (archivos JavaScript y CSS incluidos en `web/js/`).

## Funcionalidades

- Registro de usuarios de tipo docente o estudiante.
- Inicio y cierre de sesión mediante sesión JSP.
- Calendario con vistas diaria, semanal y mensual.
- Visualización del nombre de quien reservó y del espacio reservado.
- Creación de reservas indicando espacio, material, cantidad, fecha y horario.
- Validación de fechas pasadas usando la zona horaria `America/Montevideo`.
- Validación del horario institucional: de 08:00 a 22:00.
- Comprobación de reservas que se solapan para el mismo espacio y fecha.
- Cancelación de reservas únicamente por el usuario que las creó.

## Requisitos

- JDK 8 o superior (el proyecto se configuró con `source=1.8` y `target=1.8`).
- Apache NetBeans.
- Apache Tomcat compatible con la versión de JSP/Java usada por tu instalación.
- XAMPP o MySQL Server.
- MySQL Connector/J.

## Instalación y ejecución

1. Clona o descarga este repositorio.
2. Abre NetBeans y selecciona **File > Open Project**. Elige la carpeta `ProyectoERMA`.
3. Inicia Apache y MySQL desde XAMPP (o inicia Tomcat y MySQL por separado si los tienes instalados así).
4. En phpMyAdmin, crea una base de datos llamada `erma_reservas`.
5. Importa el archivo SQL de la base de datos del proyecto, si se incluye en la entrega. Si no está incluido, tendrás que crear/importar las tablas antes de ejecutar la aplicación.
6. Descarga MySQL Connector/J y copia el `.jar` dentro de `web/WEB-INF/lib/`, con el nombre `mysql-connector-j-8.4.0.jar`. Si usas otro nombre o versión, actualiza la referencia correspondiente en `nbproject/project.properties` y las librerías del proyecto en NetBeans.
7. Revisa los datos de conexión en `src/java/Persistencia/Conexion.java`:
   - Base de datos: `erma_reservas`
   - Usuario configurado actualmente: `root`
   - Contraseña configurada actualmente: vacía
8. Ejecuta el proyecto desde NetBeans. La página inicial es `index.jsp`.

## Estructura principal

```text
ProyectoERMA/
├── src/java/
│   ├── Logica/          # Clases del modelo: Usuario, Reserva, Espacio, Material...
│   └── Persistencia/    # Conexión JDBC y clases DAO
├── web/
│   ├── index.jsp        # Inicio de sesión y página inicial
│   ├── Registro.jsp     # Registro de docentes y estudiantes
│   ├── calendario.jsp   # Calendario y listado de reservas
│   ├── nuevaReserva.jsp # Formulario y lógica de creación de reservas
│   ├── cancelarReserva.jsp
│   ├── cerrarSesion.jsp
│   ├── css/
│   ├── js/
│   └── WEB-INF/lib/     # Colocar aquí MySQL Connector/J
└── nbproject/
```

## Base de datos

La aplicación espera una base de datos llamada `erma_reservas`. Según las consultas del código, utiliza como mínimo estas tablas y campos:

- `usuario`: `id`, `nombre`, `tipo`, `area`, `creado_en`.
- `docente`: `id_usuario`, `asignatura`.
- `estudiante`: `id_usuario`, `grupo`.
- `espacio`: `id`, `nombre`.
- `material`: `id`, `nombre`.
- `reserva`: `id`, `usuario_id`, `espacio_id`, `fecha`, `fechaInicio`, `fechaFin`, `recurrente`, `estado`.
- `reserva_material`: `reserva_id`, `material_id`, `cantidad`.

Este repositorio no contiene un volcado SQL de la base de datos. Por eso, para que otra persona pueda ejecutar el proyecto, es importante agregar un archivo de exportación SQL (por ejemplo `database/erma_reservas.sql`) desde phpMyAdmin, una vez que compruebes que no contiene datos personales reales.

## Consideraciones antes de publicar

- No subas contraseñas reales, datos personales de estudiantes/docentes ni copias de la base de datos con información institucional.
- `Conexion.java` contiene actualmente credenciales locales de XAMPP (`root` y contraseña vacía). Son valores de desarrollo; cámbialos por credenciales propias antes de desplegar la aplicación y nunca publiques una contraseña real.
- El proyecto utiliza JSP con código Java dentro de las páginas para mantener una implementación sencilla y acorde al alcance académico. Para una versión de producción convendría separar la lógica en servlets/controladores y reforzar la autenticación.
- La comprobación de disponibilidad se realiza antes de insertar la reserva. Para un sistema con muchos usuarios simultáneos convendría reforzarla también a nivel de base de datos/transacción.

## Autoría

Proyecto académico ERMA — Sistema de Reservas de Espacios.


## Manejo de errores

La aplicación muestra mensajes generales y comprensibles a los usuarios. Los detalles técnicos de las excepciones se registran en el log del servidor (Tomcat), mediante `application.log`, para que el administrador pueda diagnosticar problemas sin exponer información interna en la interfaz. Antes de publicar, configura credenciales de base de datos seguras y evita incluir datos personales reales.
