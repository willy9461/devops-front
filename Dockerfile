# Imagen liviana de nginx para servir contenido estático
FROM nginx:alpine

# Cloud Run inyecta la variable PORT (por defecto 8080).
# nginx por defecto escucha en el puerto 80, así que lo configuramos
# para que escuche en el puerto que Cloud Run espera.
ENV PORT=8080

# Copiamos una configuración de nginx personalizada que usa la variable PORT
COPY nginx.conf.template /etc/nginx/templates/default.conf.template

# Copiamos todo el contenido estático del front al directorio que sirve nginx
COPY . /usr/share/nginx/html

# Removemos archivos que no deben quedar dentro de la imagen final
RUN rm -f /usr/share/nginx/html/Dockerfile \
    /usr/share/nginx/html/nginx.conf.template \
    /usr/share/nginx/html/.gitignore

EXPOSE 8080

CMD ["nginx", "-g", "daemon off;"]
