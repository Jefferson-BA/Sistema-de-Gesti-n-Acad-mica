# Sistema de Gestión Académica - SEMANA_05

## 📋 Descripción
Sistema web de gestión académica desarrollado en Java con JSP, Servlet y Maven. Incluye módulos para gestión de cursos, matrículas, notas y asistencia.

## 🛠️ Tecnologías
- **Java 17**
- **Maven 3.x**
- **Apache Tomcat 7.0.47**
- **JSP/Servlet**
- **Bootstrap 5**
- **Font Awesome**
- **MySQL** (opcional)

## 🚀 Comandos de Ejecución

### Compilar y Ejecutar
```bash
mvn clean compile tomcat7:run
```

### Solo Compilar
```bash
mvn compile
```

### Limpiar Proyecto
```bash
mvn clean
```

## 🌐 Acceso
- **URL**: http://localhost:8080/SEMANA_05
- **Usuario**: admin
- **Contraseña**: admin

## 📁 Estructura del Proyecto
```
src/
├── main/
│   ├── java/com/tecsup/semana_05/
│   │   ├── controllers/     # Servlets
│   │   ├── model/          # Entidades y DAOs
│   │   └── services/       # Lógica de negocio
│   └── webapp/             # JSPs y recursos web
└── test/                   # Pruebas unitarias
```

## 🎯 Funcionalidades
- ✅ **Dashboard** con estadísticas visuales
- ✅ **Gestión de Cursos** (CRUD completo)
- ✅ **Gestión de Matrículas** con filtros
- ✅ **Gestión de Notas** con códigos de color
- ✅ **Gestión de Asistencia** con estados
- ✅ **Reportes** con gráficos interactivos
- ✅ **Diseño Responsivo** con Bootstrap 5

## 📝 Notas
- El proyecto usa almacenamiento en memoria para demostración
- Compatible con Tomcat 7+
- Requiere Java 17 o superior
