# 1. Imagen base - Python oficial versión ligera
FROM python:3.11-slim

# 2. Metadata del autor
LABEL maintainer="tu-email@ejemplo.com"
LABEL description="Mi primera aplicación Docker"

# 3. Establecer el directorio de trabajo dentro del contenedor
WORKDIR /app

# 4. Copiar el archivo de dependencias primero
COPY requirements.txt .

# 5. Instalar las librerías necesarias
RUN pip install --no-cache-dir -r requirements.txt

# 6. Copiar el código fuente (app.py) al contenedor
COPY app.py .

# 7. Informar que el contenedor escucha en el puerto 5000
EXPOSE 5000

# 8. Comando para ejecutar la app al iniciar el contenedor
CMD ["python", "app.py"]