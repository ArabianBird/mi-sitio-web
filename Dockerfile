# 1. FROM: Elegimos el molde oficial de Nginx optimizado en su versión Alpine (ultra-ligera)
FROM nginx:alpine

# 2. RUN: Preparamos el entorno borrando la página de bienvenida genérica que trae Nginx por defecto
RUN rm -rf /usr/share/nginx/html/*

# 3. COPY: Inyectamos de forma permanente TODO tu código frontend dentro de la ruta web de Nginx
COPY ./index.html ./estilos.css ./script.js /usr/share/nginx/html/

# 4. EXPOSE: Documentamos que este contenedor atenderá tráfico nativamente en el puerto web estándar
EXPOSE 80

# 5. CMD: El botón de encendido. Arranca Nginx en primer plano para mantener vivo el contenedor
CMD ["nginx", "-g", "daemon off;"]
