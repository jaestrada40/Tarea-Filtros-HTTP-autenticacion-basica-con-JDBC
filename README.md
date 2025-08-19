# ShopLite - Sistema de Gestión de Productos

## Configuración de la Base de Datos

### Crear la base de datos
```sql
CREATE DATABASE shoplite;
```

### Ejecutar el script de configuración
```bash
psql -U postgres -d shoplite -f database_setup.sql
```

### Verificar la conexión
El archivo `src/main/java/com/darwinruiz/shoplite/database/DbConnection.java` contiene la configuración de conexión:
- URL: `jdbc:postgresql://localhost:5432/shoplite`
- Usuario: `postgres`
- Contraseña: `admin123`

## Usuarios de Prueba
El sistema incluye los siguientes usuarios de prueba:

| Usuario | Contraseña | Rol    | Estado |
|---------|------------|--------|--------|
| admin   | admin123   | ADMIN  | Activo |
| user1   | user123    | USER   | Activo |
| user2   | user123    | USER   | Inactivo |

## Estructura del Proyecto

```
src/main/java/com/darwinruiz/shoplite/
├── controllers/          # Controladores HTTP (Servlets)
├── database/            # Configuración de conexión a BD
├── filters/             # Filtros de seguridad
├── models/              # Modelos de datos
├── repositories/        # Interfaces e implementaciones de repositorios
│   └── impl/           # Implementaciones JDBC
└── services/            # Interfaces e implementaciones de servicios
    └── impl/           # Implementaciones de servicios
```

## Arquitectura

El proyecto sigue una arquitectura en capas:

1. **Controllers (Servlets)**: Manejan las peticiones HTTP
2. **Services**: Contienen la lógica de negocio
3. **Repositories**: Acceden a la base de datos usando JDBC
4. **Models**: Representan las entidades del sistema

## Funcionalidades

### Usuarios
- **ADMIN**: Puede crear, editar y eliminar productos
- **USER**: Solo puede ver productos

### Productos
- Lista paginada de productos
- Creación de nuevos productos (solo ADMIN)
- Visualización de stock y precios

### Seguridad
- Filtros de autenticación para rutas protegidas
- Filtros de autorización para rutas administrativas
- Sesiones HTTP con timeout configurable

## Compilación y Despliegue

### Acceder a la aplicación
- URL: `http://localhost:8080/ShopLite/`
- Login: `http://localhost:8080/ShopLite/login.jsp`

## Rutas de la Aplicación

- `/` - Página principal (redirige a login si no autenticado)
- `/login.jsp` - Formulario de login
- `/auth/login` - Procesamiento de login
- `/auth/logout` - Cerrar sesión
- `/home` - Lista de productos (requiere autenticación)
- `/admin` - Formulario de nuevo producto (solo ADMIN)

## Filtros de Seguridad

- **AuthFilter**: Protege todas las rutas `/app/*`
- **AdminFilter**: Protege las rutas administrativas `/app/users/*`

