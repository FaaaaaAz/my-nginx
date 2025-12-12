# Usamos la imagen oficial de nginx
FROM nginx:stable

# Copiamos contenido web personalizado
COPY ./html /usr/share/nginx/html

# Exponemos el puerto
EXPOSE 80

# No es necesario sobrescribir CMD; usamos el CMD por defecto de nginx
