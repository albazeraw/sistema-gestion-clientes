# 👥 Sistema Web de Gestión de Clientes

![Java](https://img.shields.io/badge/Java-ED8B00?style=for-the-badge&logo=openjdk&logoColor=white)
![JSP](https://img.shields.io/badge/JSP-ED8B00?style=for-the-badge)
![Servlets](https://img.shields.io/badge/Servlets-ED8B00?style=for-the-badge)
![MySQL](https://img.shields.io/badge/MySQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![Bootstrap](https://img.shields.io/badge/Bootstrap-7952B3?style=for-the-badge&logo=bootstrap&logoColor=white)
![Tomcat](https://img.shields.io/badge/Apache_Tomcat-F8DC75?style=for-the-badge&logo=apachetomcat&logoColor=black)

## 📖 Descripción del proyecto

Aplicación web desarrollada en Java con JSP, Servlets y MySQL, destinada al registro y consulta de clientes.

El sistema permite autenticar usuarios, registrar información personal y de contacto de los clientes, validar los datos ingresados y consultar los registros almacenados en una base de datos relacional.

Proyecto académico desarrollado en el marco de la materia Programación IV de la Tecnicatura Universitaria en Programación de la UTN FRGP.

---

## ⚙️ Funcionalidades principales

### Inicio de sesión

- Autenticación mediante usuario y contraseña.
- Validación de credenciales mediante la base de datos.
- Manejo de sesiones de usuario.
- Mensajes de error ante credenciales incorrectas.

### Gestión de clientes

- Registro de nuevos clientes.
- Carga de datos personales y de contacto.
- Validación de campos obligatorios.
- Validación de DNI, CUIL, correo electrónico y teléfono.
- Almacenamiento persistente mediante JDBC.

### Listado de clientes

- Consulta de clientes registrados.
- Visualización de información mediante tablas.
- Recuperación de registros desde MySQL.
- Navegación entre el formulario de alta y el listado de clientes.

### Acceso a datos

- Implementación del patrón DAO.
- Conexión a MySQL mediante JDBC.
- Separación de la lógica de negocio y el acceso a datos.

---

## 💻 Tecnologías utilizadas

| Tecnología | Aplicación |
|---|---|
| Java | Lenguaje de programación |
| JSP | Generación de páginas dinámicas |
| Servlets | Procesamiento de solicitudes HTTP |
| HTML y CSS | Interfaz de usuario |
| Bootstrap | Diseño visual |
| MySQL | Base de datos relacional |
| JDBC | Conexión y acceso a datos |
| JSTL | Presentación de datos |
| Apache Tomcat | Servidor de aplicaciones web |
| Eclipse | Entorno de desarrollo |

---

## 📸 Capturas del sistema

### Inicio de sesión

![Inicio de sesión](capturas/login.webp)

### Formulario de alta de clientes

![Alta de cliente](capturas/alta-cliente.webp)

### Listado de clientes

![Listado de clientes](capturas/listado-clientes.webp)

Las capturas del sistema contienen datos ficticios utilizados con fines de demostración.

---

## 📂 Estructura del proyecto

| Directorio o archivo | Contenido |
|---|---|
| src/main/java | Código fuente Java, entidades, DAO y Servlets |
| src/main/webapp | Páginas JSP y recursos web |
| capturas | Imágenes del funcionamiento del sistema |
| sistema_clientes.sql | Script de creación de la base de datos |

---

## 🗄️ Base de datos

El sistema utiliza una base de datos relacional denominada `sistema_clientes`, compuesta por dos tablas principales:

- **usuarios:** Almacenamiento de usuarios y credenciales para el inicio de sesión.
- **clientes:** Almacenamiento de datos personales y de contacto de los clientes.

El repositorio incluye el script SQL con la estructura de la base de datos, un usuario de prueba y 11 clientes ficticios.

[Ver script de base de datos](sistema_clientes.sql)

---

## 🚀 Instalación y ejecución

### Requisitos

- Java JDK.
- Eclipse IDE.
- Apache Tomcat compatible con javax.servlet.
- MySQL Server.
- MySQL Workbench o cliente SQL equivalente.
- MySQL Connector/J.
- JSTL.

### Pasos de instalación

1. Clonar o descargar el repositorio.
2. Iniciar el servicio de MySQL Server.
3. Ejecutar el script `sistema_clientes.sql` en una base de pruebas nueva.
4. Importar el proyecto en Eclipse.
5. Configurar Apache Tomcat.
6. Verificar las dependencias del proyecto.
7. Configurar las credenciales de MySQL en la clase de conexión.
8. Ejecutar el proyecto mediante Run As > Run on Server.

### Usuario de prueba

| Campo | Valor |
|---|---|
| Usuario | admin |
| Contraseña | pass |

Las credenciales proporcionadas son exclusivamente para pruebas locales. El sistema fue desarrollado con fines educativos y no está preparado para un entorno de producción.

---

## 👨‍💻 Desarrollador

**Albano Suárez**

- GitHub: [@albazeraw](https://github.com/albazeraw)
- Universidad Tecnológica Nacional - FRGP.
- Tecnicatura Universitaria en Programación.

---

## 📄 Contexto académico

Proyecto académico colaborativo desarrollado con fines educativos en el marco de la materia Programación IV de la Universidad Tecnológica Nacional.
