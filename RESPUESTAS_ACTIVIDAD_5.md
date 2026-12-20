# Actividad 5 — Respuestas de comprensión

## Pregunta a) ¿Cuál es la diferencia entre una imagen Docker y un contenedor?

Una **imagen Docker** es una plantilla inmutable de solo lectura (por ejemplo, `catalogo-express:v1` o `api-evaluacion:v2`) construida a partir de un `Dockerfile`, que empaqueta el sistema base, las dependencias, el código de la aplicación y las instrucciones de arranque.

Un **contenedor** (por ejemplo, `web-catalogo`, `api-dev-eval`, `api-prod-eval` o `postgres-eval`) es una instancia ejecutable creada a partir de una imagen. A diferencia de la imagen, el contenedor posee estado en ejecución (iniciado o detenido), una capa escribible propia, asignación de puertos (`-p`) y variables de entorno específicas. De una misma imagen pueden crearse múltiples contenedores independientes.

## Pregunta b) ¿Por qué `api-dev-eval` y `api-prod-eval` pueden usar la misma imagen aunque respondan con entornos distintos?

Porque la imagen `api-evaluacion:v2` está diseñada para ser independiente del entorno: `.dockerignore` excluye los archivos `.env` y `.env.*` durante la construcción de la imagen, y `server.js` lee la configuración dinámicamente desde `process.env.ENTORNO` y `process.env.PORT` en tiempo de ejecución.

Al iniciar cada contenedor con `--env-file`, Docker inyecta un conjunto distinto de variables de entorno en cada instancia:
- `api-dev-eval` recibe `.env.dev` (`ENTORNO=desarrollo`) y se publica en el puerto `3007`.
- `api-prod-eval` recibe `.env.prod` (`ENTORNO=produccion`) y se publica en el puerto `3008`.

De este modo, ambos contenedores ejecutan exactamente el mismo código e imagen, pero responden con el entorno configurado al arrancarlos.
