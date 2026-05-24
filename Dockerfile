# definir de que tipo de imagen va a partir
FROM python:3.12-slim

# mis datos

LABEL maintainers="Rafael pprietos@est.ups.edu.ec"
LABEL version="1.0.0"
LABEL description="Trabajo enpaquetamiento de tabla de noticas colaborativo"

# definir mis variables de entorno
ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PORT=5000

# creacion de usuario esto para cumplir con la pregunta respondida en la etapa 1
RUN groupadd -r noticegroup && useradd -r -g noticegroup noticeuser

# vamos a definir donde se va a trabajar
WORKDIR /app

# dependencias
COPY requirements.txt .
# instalar las dependencias
RUN pip install --no--cache-dir -r requirements.txt gunicorn
# copiar el resto del codigo fuente
COPY . .
# asignar una propiedad a los archivos sin privilegios
RUN chown -R noticeuser:noticegroup /app
# quitar los privilegios de root
USER noticeuser
# documentacion de red
EXPOSE $PORT
# comando para arrancar el servidor
CMD gunicorn --bind 0.0.0.0:$PORT run:app
