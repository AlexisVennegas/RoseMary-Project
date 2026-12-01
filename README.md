
# 🌹 RoseMary

**RoseMary** es una aplicación web orientada a la venta online de flores y ramos personalizados. La plataforma permitirá a los usuarios navegar por un catálogo de productos florales, consultar información detallada de cada ramo, gestionar un carrito de compra y realizar pedidos simulados.

Los clientes podrán registrarse e iniciar sesión para acceder a funcionalidades personalizadas, como la gestión de compras y la creación de ramos propios mediante la selección de diferentes tipos de flores.

Por otro lado, el sistema contará con un panel de administración desde el que los administradores podrán gestionar el catálogo mediante operaciones de alta, consulta, modificación y eliminación de productos, así como controlar el stock disponible.

La aplicación será desarrollada utilizando **Java 17, Servlets, JSP, Hibernate/JPA y MySQL**, implementando mecanismos de seguridad para la autenticación de usuarios y el almacenamiento seguro de contraseñas. Además, se incorporarán funcionalidades complementarias como la gestión del consentimiento de cookies y la selección entre modo claro y modo oscuro para mejorar la experiencia de usuario.

La interfaz seguirá una línea visual elegante y moderna inspirada en la estética de una floristería profesional, utilizando una combinación de colores suaves y elementos gráficos relacionados con el mundo floral.

---

## Objetivo del proyecto

Desarrollar una aplicación web transaccional para una floristería online denominada **RoseMary**, que permita a los usuarios consultar y adquirir ramos de flores de forma sencilla y segura.

Además de la compra de productos existentes, la plataforma ofrecerá la posibilidad de crear composiciones florales personalizadas, adaptadas a las preferencias de cada cliente.

El proyecto tiene como finalidad aplicar los conocimientos adquiridos sobre programación web en Java, utilizando Servlets, JSP, Hibernate y bases de datos relacionales, siguiendo una arquitectura **MVC** que garantice una correcta separación de responsabilidades, mantenibilidad y escalabilidad del sistema.

---

## 1.1. Requisitos funcionales

- **Página Registro:** los usuarios crearán una cuenta proporcionando nombre, correo electrónico y contraseña. El sistema validará los datos antes de almacenarlos.
- **Página Login:** permitirá a los usuarios registrados acceder a la aplicación mediante credenciales válidas.
- **Página Catálogo de flores:** permitir a cualquier usuario visualizar el catálogo de flores disponibles con detalles o curiosidades de cada flor individual.
- **Búsqueda y filtrado de flores:** permitir a cualquier usuario visualizar el catálogo de flores disponibles o buscarlas mediante un texto de búsqueda.
- **Página perfil de usuario:** el usuario verá sus preferencias o pedidos anteriores *(opcional)*.
- **Página para crear tu ramo:** permitir al usuario crear su propio ramo eligiendo las flores una a una, junto a follaje y jarrón.
- **Cambio de tema visual:** permite alternar entre modo claro y modo oscuro.
- **Gestión del carrito de compra:** permitir añadir, modificar y eliminar productos del carrito.
- **Visualización del detalle de una flor (en el catálogo):** permite consultar información detallada de una flor, incluyendo descripción, precio e imagen.
- **Página Cookies:** recoge nuestros requisitos de cookies y ofrece información detallada del tratamiento de datos.

---

## 1.2. Requisitos no funcionales

- **Rendimiento:** la aplicación deberá responder a las peticiones habituales en un tiempo adecuado, sin afectar a la experiencia de usuario.
- **Seguridad (contraseñas y ataques SQL):** las contraseñas se almacenan cifradas (hash) y la aplicación estará protegida frente a ataques de inyección SQL.
- **Persistencia de datos:** la información se almacenará en una base de datos MySQL (compatible con MariaDB) mediante Hibernate/JPA.

---

## Tecnologías

| Área                     | Tecnología               |
| ------------------------- | ------------------------- |
| Servidor                  | Apache Tomcat             |
| Lenguaje de la lógica    | Java 21 (Servlets y JSP) |
| Lenguaje de la apariencia | HTML y CSS                |
| Framework de persistencia | Hibernate / JPA           |
| Base de datos             | MySQL / MariaDB           |
| Gestión del proyecto     | Maven                     |
| Arquitectura              | MVC                       |

---

## Repositorio

Código fuente en GitHub: [AlexisVennegas/RoseMary-Project](https://github.com/AlexisVennegas/RoseMary-Project)

```bash
git clone https://github.com/AlexisVennegas/RoseMary-Project.git
```
