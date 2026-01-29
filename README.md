# LVL Back Mobile API


## Requisitos 

- Node.js 22.14.0 o superios
- PostgreSQL 16
- npm o yarn
- Git

## Instalación

### 1. Clonar el repositorio

```bash
git clone <url-del-repositorio>
cd lvl-back-mobile
```

### 2. Instalar dependencias

```bash
npm install
```

### 3. Configurar variables de entorno

Crea un archivo `.env` en la raíz del proyecto copiando el ejemplo `.env.example`

Edita el archivo `.env` con tus credenciales:

```env
# Base de datos

DATABASE_URL="postgresql://lvl_user:lvl_password@localhost:5432/lvl_mobile_db?schema=public"

# Aplicación
PORT=3000


# JWT Configuracioon
JWT_SECRET="your-super-secret-jwt-key-change-this-in-production-min-32-chars"
JWT_EXPIRES_IN="24h"
JWT_REFRESH_SECRET="your-super-secret-refresh-jwt-key-change-this-in-production-min-32-chars"
JWT_REFRESH_EXPIRES_IN="7d"
```

### 4. Configurar la base de datos PostgreSQL

#### Opción A: Usando Docker (Recomendado)

```bash
docker-compose up -d
```

#### Opción B: PostgreSQL local

Crea la base de datos manualmente:

```sql
CREATE DATABASE lvl_mobile_db;
CREATE USER lvl_user WITH PASSWORD 'lvl_password';
GRANT ALL PRIVILEGES ON DATABASE lvl_mobile_db TO lvl_user;
```

### 5. Ejecutar migraciones de Prisma

```bash
npx prisma migrate dev
```

### 6. Generar el cliente de Prisma

```bash
npx prisma generate
```

### 7. Importar datos

Tenemos dos archivos `.sql` uno de la estructura de la base de datos y la otra para llenar con datos de prueba

CREDENCIALES DE ACCESO
 
 Email: admin@lvl.com          | Password: password123

```bash
npm run seed
```

### 8. Iniciar el servidor

#### Modo desarrollo (con hot-reload)

```bash
npm run start:dev
```


El servidor estará disponible en: `http://localhost:3000` por defecto

### 9. Prueba endPoint

Importar el archivo de `resources` llamado `insomnia` para testear rápidamente.

Está categorizado por end Point por Vista.