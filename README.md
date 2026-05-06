# Sistema de Gestión Marítima - Buffalo Framework 🚢

Laboratorio 04 - Go + Buffalo Framework  
**Curso:** Ingeniería Web  
**Universidad:** La Salle Arequipa

---

## Descripción

Sistema de gestión marítima con CRUD completo desarrollado con **Buffalo Framework** en Go y PostgreSQL. Permite crear, leer, actualizar y eliminar embarcaciones, alertas, zonas marítimas e incidentes SAR.

---

## Tecnologías

| Herramienta | Versión | Uso |
|-------------|---------|-----|
| Go | 1.26.2 | Lenguaje base |
| Buffalo | v0.18.14 | Framework web |
| PostgreSQL | 18.3 | Base de datos |
| Pop/Soda | v6 | ORM de Buffalo |
| Plush | v5 | Motor de templates |

---

## Estructura del Proyecto

```
maritime_buffalo/
├── actions/               # Controladores + templates
│   ├── app.go             # Rutas y middleware
│   ├── home.go            # Handler inicio
│   ├── embarcacions.go    # CRUD embarcaciones
│   ├── alertas.go         # CRUD alertas
│   ├── zonas.go           # CRUD zonas
│   ├── incidentes.go      # CRUD incidentes
│   ├── render.go          # Motor de templates
│   └── templates/         # Templates HTML
├── models/                # Modelos de datos
│   ├── embarcacion.go
│   ├── alerta.go
│   ├── zona.go
│   └── incidente.go
├── migrations/            # Migraciones de BD
├── database.yml           # Configuración PostgreSQL
└── go.mod                 # Dependencias Go
```

---

## Requisitos

| Herramienta | Versión mínima |
|-------------|----------------|
| Go | 1.21+ |
| Buffalo | v0.18.14 |
| PostgreSQL | 14+ |

---

## Instalación

**1. Instalar Go (Fedora):**
```bash
sudo dnf install golang -y
```

**2. Instalar Buffalo:**
```bash
go install github.com/gobuffalo/cli/cmd/buffalo@latest
export PATH=$PATH:$(go env GOPATH)/bin
```

**3. Clonar repositorio:**
```bash
git clone https://github.com/userly03/go-hugo.git
cd go-hugo/maritime_buffalo
```

**4. Configurar base de datos en `database.yml`:**
```yaml
development:
  dialect: postgres
  database: maritime_buffalo_development
  user: tu_usuario
  password: tu_password
  host: 127.0.0.1
  pool: 5
```

**5. Crear base de datos y migrar:**
```bash
buffalo pop create -a
buffalo pop migrate
```

**6. Ejecutar servidor:**
```bash
buffalo dev
```

**7. Abrir en navegador:**
```
http://localhost:3000
```

---

## CRUD disponible

| Entidad | Listar | Crear | Ver | Editar | Eliminar |
|---------|--------|-------|-----|--------|----------|
| Embarcaciones | ✅ | ✅ | ✅ | ✅ | ✅ |
| Alertas | ✅ | ✅ | ✅ | ✅ | ✅ |
| Zonas | ✅ | ✅ | ✅ | ✅ | ✅ |
| Incidentes SAR | ✅ | ✅ | ✅ | ✅ | ✅ |

---

## Rutas disponibles

```
GET    /                      → Inicio
GET    /embarcacions          → Lista embarcaciones
POST   /embarcacions          → Crear embarcacion
GET    /embarcacions/{id}     → Ver embarcacion
PUT    /embarcacions/{id}     → Actualizar embarcacion
DELETE /embarcacions/{id}     → Eliminar embarcacion
GET    /alertas               → Lista alertas
GET    /zonas                 → Lista zonas
GET    /incidentes            → Lista incidentes
```

---

## Integrantes

| Nombre | Rol |
|--------|-----|
| Integrante 1 | Desarrollador |
| Integrante 2 | Desarrollador |
| Integrante 3 | Desarrollador |
| Integrante 4 | Desarrollador |

---

## Docente

**Richart Escobedo Quispe**  
r.escobedo@ulasalle.edu.pe  
Universidad La Salle Arequipa
```

