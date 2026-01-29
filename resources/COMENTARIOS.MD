# REPORTE DE DESARROLLO

## 1. PROBLEMAS IDENTIFICADOS Y RESUELTOS

### 1.1 Campo "Categoría" inexistente en creación de proyectos

**Problema:**
La funcionalidad de búsqueda avanzada incluía un filtro por "Categoría", pero el formulario de creación de proyectos no contemplaba este campo. Esto generaba inconsistencia entre las capacidades de búsqueda y los datos disponibles.

**Solución implementada:**
Se agregó el campo "category" al DTO de creación de proyectos y al schema de la base de datos, permitiendo que los proyectos sean categorizados desde su creación aunque creo que lo mejor debió ser implementar una tabla para ello.

### 1.2 Código de proyecto no solicitado en creación

**Problema:**
El sistema de búsqueda permitía filtrar por "Código de Proyecto" (ejemplo: ATA-2), pero este campo no era requerido ni visible en el formulario de creación de proyectos.

**Solución implementada:**
Se añadió el campo "code" como obligatorio en el DTO de creación, estableciendo validación de unicidad para evitar duplicados en la base de datos.

## 2. IMPLEMENTACIONES ADICIONALES

### 2.1 Sistema de roles y cargos

Se implementó una arquitectura de permisos de dos niveles:

**Roles:** Definen la posición del usuario dentro de la empresa (Administrador, Project Manager, Desarrollador, Diseñador, QA Tester, etc.)

**Cargos:** Definen la función específica del usuario dentro de un proyecto (Project Lead, Backend Developer, Frontend Developer, UI/UX Designer, etc.)

Esta separación permite mayor flexibilidad: un usuario puede tener un rol fijo en la empresa pero desempeñar diferentes cargos según el proyecto.

### 2.2 Sistema de miembros de proyecto con asignación automática

Se creó la tabla ProjectMember para gestionar la participación de usuarios en proyectos. Se implementó la funcionalidad de compartir proyectos automáticamente:

Cuando el campo "isShared" se establece en true y el proyecto tiene una compañía asociada, todos los usuarios de esa compañía son agregados automáticamente como miembros del proyecto (excepto el propietario).

Esta lógica aplica tanto en la creación como en la actualización de proyectos.

## 3. MEJORAS SUGERIDAS PARA FUTURAS ITERACIONES

### 3.1 Estandarización del campo icono

Actualmente el campo "icon" se almacena como texto libre y se utiliza en búsquedas. Se recomienda:

- Implementar validación en el backend

### 3.2 Gestión de imágenes de perfil

El sistema actual permite almacenar URLs de imágenes de perfil, pero requiere mejoras:
- Validación de formato y tamaño de imágenes

