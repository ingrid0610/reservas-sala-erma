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

- JDK 8 o superior.
- Apache NetBeans.
- Apache Tomcat compatible con la versión de JSP/Java utilizada.
- XAMPP o MySQL Server.
- MySQL Connector/J.

## Instalación y ejecución

### 1. Descargar el proyecto

Clona o descarga este repositorio.

Abre NetBeans y selecciona **File > Open Project**. Elige la carpeta `ProyectoERMA`.

### 2. Iniciar los servicios

Inicia Apache y MySQL desde el panel de control de XAMPP.

Si utilizas instalaciones independientes, asegúrate de que Tomcat y MySQL estén funcionando.

### 3. Instalar la base de datos

ERMA incluye un archivo SQL para crear la base de datos y cargar los registros de prueba.

1. Abre tu navegador y accede a [phpMyAdmin](http://localhost/phpmyadmin).
2. Selecciona la opción **Importar**.
3. Haz clic en **Seleccionar archivo**.
4. Busca `database/erma_reservas.sql` dentro del proyecto.
5. Comprueba que el formato seleccionado sea SQL.
6. Haz clic en **Importar** o **Continuar**.

El script creará la base de datos `erma_reservas`, sus tablas, relaciones y registros de prueba.

### 4. Configurar MySQL Connector/J

Descarga MySQL Connector/J y coloca el archivo `.jar` dentro de `web/WEB-INF/lib/`.

Si utilizas la versión 8.4.0, el archivo puede llamarse:

`mysql-connector-j-8.4.0.jar`

Si utilizas otra versión, actualiza las referencias correspondientes en `nbproject/project.properties` y en las librerías del proyecto en NetBeans.

### 5. Configurar la conexión a la base de datos

Revisa los datos de conexión en:

`src/java/Persistencia/Conexion.java`

La configuración debe coincidir con tu instalación de MySQL:

- Base de datos: `erma_reservas`.
- Usuario: el usuario configurado en tu servidor MySQL.
- Contraseña: la correspondiente a ese usuario.

### 6. Ejecutar el proyecto

Configura Apache Tomcat como servidor en NetBeans y ejecuta el proyecto.

La página inicial es `index.jsp`.

## Estructura principal

```text
ProyectoERMA/
├── database/
│   └── erma_reservas.sql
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
│   └── WEB-INF/lib/     # MySQL Connector/J
└── nbproject/
```

## Base de datos

La aplicación utiliza una base de datos MySQL llamada `erma_reservas`.

Las principales tablas son:

- `usuario`: almacena la información de los usuarios.
- `docente`: contiene información complementaria de los docentes.
- `estudiante`: contiene información complementaria de los estudiantes.
- `espacio`: registra los espacios disponibles para reservar.
- `material`: almacena los materiales disponibles.
- `reserva`: registra las reservas realizadas.
- `reserva_material`: relaciona las reservas con los materiales solicitados y sus cantidades.

El script de instalación se encuentra en `database/erma_reservas.sql`.

## Datos de prueba

El proyecto incluye registros ficticios para facilitar las pruebas de las funcionalidades principales.

Estos datos permiten consultar usuarios, espacios, materiales y reservas sin utilizar información personal real.

## Consideraciones antes de publicar

- No subir contraseñas reales, datos personales de estudiantes/docentes ni copias de bases de datos con información institucional.
- `Conexion.java` puede contener credenciales locales de XAMPP. Utiliza credenciales propias para tu entorno y evita publicar contraseñas reales.
- El proyecto utiliza JSP con código Java dentro de las páginas para mantener una implementación sencilla y acorde al alcance académico. Para una versión de producción convendría separar la lógica en servlets/controladores y reforzar la autenticación.
- La comprobación de disponibilidad se realiza antes de insertar la reserva. Para un sistema con muchos usuarios simultáneos convendría reforzarla también a nivel de base de datos y transacciones.

## Manejo de errores

La aplicación muestra mensajes generales y comprensibles a los usuarios. Los detalles técnicos de las excepciones se registran en el log del servidor Tomcat, mediante `application.log`, para facilitar el diagnóstico de problemas sin exponer información interna en la interfaz.

## Autoría

Proyecto académico ERMA — Sistema de Reservas de Espacios.
