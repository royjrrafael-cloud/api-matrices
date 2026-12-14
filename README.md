# API REST de multiplicación de matrices

Evaluación de Unidad II – Lenguajes de Programación II.

La API recibe dos matrices en JSON, comprueba que se puedan multiplicar y devuelve el
producto. Para usarla hay que iniciar sesión: el login entrega un token JWT que luego
se envía en la cabecera `Authorization: Bearer <token>`.

## Endpoints

| Método | Ruta | Qué hace | Token |
|---|---|---|---|
| POST | `/login` | Recibe usuario y contraseña y devuelve el token | No |
| POST | `/multiplica` | Multiplica `matriz_a` por `matriz_b` | Sí |
| GET | `/credenciales` | Muestra id, usuario y nombre (sin contraseña) | Sí |

Documentación interactiva: `/docs`.

## Usuarios de prueba (creados por script.sql)

| Usuario | Contraseña |
|---|---|
| alumno | Alumno2026! |
| docente | Docente2026! |

## Validaciones

- Las matrices no pueden estar vacías y todas sus filas deben tener el mismo largo.
- Solo se aceptan números finitos; máximo 100 x 100.
- Las columnas de A deben coincidir con las filas de B. Si no, responde 422 con el motivo.
- Sin token, con token alterado o vencido: 401. Credenciales incorrectas: 401.
- Si la base de datos no responde: 503.

## Estructura

```
app/
  main.py          crea la app y maneja errores
  config.py        variables de entorno
  database.py      conexión SQLAlchemy
  models.py        tabla usuarios
  schemas.py       modelos y validaciones Pydantic
  security.py      bcrypt, JWT y dependencia de autenticación
  routers/
    auth.py        /login y /credenciales
    matrices.py    /multiplica
script.sql         base de datos, tabla y usuarios de prueba
requests.http      ejemplos de las peticiones
```

## Ejecución local

```bash
pip install -r requirements.txt
cp .env.example .env        # completar DATABASE_URL y SECRET_KEY
uvicorn app.main:app --reload
```

## Despliegue (ejemplo con Render)

1. Crear una base PostgreSQL en Render (o Neon/Railway) y ejecutar `script.sql`
   desde la sección "Tabla" con psql o el editor SQL del servicio.
2. Subir este proyecto a GitHub y crear un *Web Service* conectado al repositorio.
3. Build command: `pip install -r requirements.txt`
4. Start command: `uvicorn app.main:app --host 0.0.0.0 --port $PORT`
5. Variables de entorno: `DATABASE_URL` (la "External/Internal Database URL"),
   `SECRET_KEY` (texto aleatorio de 32+ caracteres) y `TOKEN_MINUTOS`.
6. Abrir la URL pública, comprobar `/docs` y probar `requests.http` cambiando `@baseUrl`.
