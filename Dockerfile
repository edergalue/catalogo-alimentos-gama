FROM nginx:alpine

# Reemplazar configuración por defecto de Nginx
RUN rm -f /etc/nginx/conf.d/default.conf
COPY nginx.conf /etc/nginx/conf.d/default.conf

# Copiar el frontend estático
COPY index.html /usr/share/nginx/html/index.html

COPY imagenes /usr/share/nginx/html/imagenes

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
