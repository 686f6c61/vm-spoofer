# Landing de vm-spoofer: index.html autocontenido servido por nginx.
# No hay fase de build: el HTML lleva el CSS embebido y no depende de npm.
FROM nginx:alpine
COPY index.html /usr/share/nginx/html/index.html
COPY nginx.conf /etc/nginx/conf.d/default.conf
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
