# LUMÉ – Sistema de Gestión y Tienda Virtual de Velas Aromáticas

**Proyecto Final | Programación de Aplicaciones Web Progresivas**  
**Grupo:** IEVN1001

## Descripción del proyecto

LUMÉ es una aplicación web progresiva (PWA) desarrollada para una marca ficticia de velas aromáticas artesanales. Su propósito es integrar la administración de un negocio con una tienda virtual, permitiendo gestionar los procesos internos y facilitar la compra de productos a través de una plataforma digital.

El sistema permite administrar desde la adquisición de materias primas y la elaboración de velas hasta el control de inventarios, la publicación de productos y la gestión de pedidos y ventas.

Además, cuenta con una interfaz orientada al cliente que permite consultar el catálogo, registrarse, iniciar sesión y realizar compras en línea.


## Estructura general del proyecto

El proyecto está organizado en dos partes principales:

- **Frontend:** interfaz de usuario, navegación, módulos administrativos y tienda virtual.
- **Backend:** API, procesamiento de información y conexión con la base de datos MySQL.

## Instalación y ejecución

### Requisitos previos

- Node.js y npm.
- Angular CLI.
- Python.
- MySQL.
- Git.

### 1. Clonar el repositorio

```bash
git clone URL_DEL_REPOSITORIO
```

### 2. Ejecutar el frontend

Ingresar a la carpeta del frontend:

```bash
cd angular
```

Instalar dependencias:

```bash
npm install
```

Iniciar la aplicación:

```bash
ng serve
```

Abrir en el navegador:

```text
http://localhost:4200
```

### 3. Ejecutar el backend

Ingresar a la carpeta del backend:

```bash
cd flask
```

Crear y activar un entorno virtual, si todavía no existe:

```bash
python -m venv venv
```

En Windows:

```bash
venv\Scripts\activate
```

Instalar las dependencias:

```bash
pip install -r requirements.txt
```

Iniciar el servidor según la configuración del proyecto:

```bash
python servidor.py
```

**Nota:** Es necesario configurar la conexión a MySQL y las variables de entorno correspondientes antes de ejecutar el sistema.

## Equipo de desarrollo

| Integrante | Matrícula |
|---|---|
| Luis Eduardo Cardiel Macías | 23001164 |
| Ángel Gabriel Fernández Martínez | 23002607 |
| Omar Rafael Martínez Ríos | 23002004 |
| Regina Ruiz González | 23001921 |

**Docente:** Roberto Cardiel Rodríguez

**Materia:** Programación de Aplicaciones Web Progresivas  
**Grupo:** IEVN1001

Cuenta Panel Administrador
admini@lume.mx
12345678


© 2026 LUMÉ | Proyecto académico.