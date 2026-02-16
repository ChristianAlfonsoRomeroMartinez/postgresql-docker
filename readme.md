# Proyecto PostgreSQL con Docker

Este proyecto configura una instancia de base de datos PostgreSQL utilizando Docker Compose. Incluye configuración para persistencia de datos y scripts de ejemplo.

## Requisitos Previos

Asegúrate de tener instalados los siguientes componentes:
- [Docker Engine](https://docs.docker.com/engine/install/)
- [Docker Compose](https://docs.docker.com/compose/install/)

## Instrucciones de Uso

### 1. Iniciar el servicio
Para levantar el contenedor de la base de datos en segundo plano (modo detached), ejecuta el siguiente comando en la terminal:

```bash
docker-compose up -d
```

Este comando descargará la imagen necesaria y levantará el servicio escuchando en el puerto configurado.

### 2. Verificar el estado
Puedes comprobar que el contenedor está ejecutándose correctamente con:

```bash
docker ps
```
Deberías ver un contenedor activo llamado `postgresproyect`.

### 3. Cargar datos iniciales
**¡Automático!** 
Gracias a la configuración actualizada, los scripts `example.sql` (creación de tablas) y `data.sql` (inserción de datos) se ejecutarán automáticamente **la primera vez** que se inicie el contenedor.

Si necesitas reiniciar la base de datos desde cero (para que se vuelvan a ejecutar los scripts), debes detener el contenedor y borrar el volumen asociado:

```bash
docker-compose down -v
docker-compose up -d
```

### 4. Detener el servicio
Para detener los contenedores sin borrar los datos:
```bash
docker-compose down
```

Si deseas detenerlo y **borrar todo** (incluida la base de datos persistente) para forzar una reinicialización limpia:
```bash
docker-compose down -v
```

## Configuración y Conexión

La base de datos está configurada con los siguientes parámetros por defecto (definidos en `docker-compose.yml`):

| Parámetro | Valor |
|-----------|-------|
| **Host** | `localhost` |
| **Puerto** | `5440` (Mapeado al 5432 interno) |
| **Usuario** | `postgres` |
| **Contraseña** | `password` |
| **Base de Datos** | `postgres` |

Puedes usar estos datos para conectar clientes externos como **DBeaver**, **pgAdmin** o **TablePlus**.

## Estructura de Archivos

- `docker-compose.yml`: Define el servicio de PostgreSQL, sus variables de entorno y volúmenes.
- `postgres_data/`: Carpeta con los scripts SQL que se ejecutan al iniciar un contenedor nuevo.
- `postgres_data_vol`: Volumen de Docker (no visible directamente en archivos) donde se persisten los datos.

---
**Nota:** Si encuentras errores de versión con la imagen `postgres:18.2` en el `docker-compose.yml`, se recomienda cambiarla a una versión estable existente como `postgres:16.2` o `postgres:latest`.
