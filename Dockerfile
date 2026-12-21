# Landing de vm-spoofer: index.html autocontenido servido por nginx.
# No hay fase de build: el HTML lleva el CSS embebido y no depende de npm.
# nginx-unprivileged corre como uid=101 (nginx) y escucha en 8080.
FROM nginxinc/nginx-unprivileged:alpine
COPY index.html /usr/share/nginx/html/index.html
COPY nginx.conf /etc/nginx/conf.d/default.conf
# Los COPY quedan en 644 (lectura para uid=101).
USER root
RUN chmod 644 /usr/share/nginx/html/index.html /etc/nginx/conf.d/default.conf
USER 101
EXPOSE 8080
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD curl -fsS http://127.0.0.1:8080/ >/dev/null || exit 1
CMD ["nginx", "-g", "daemon off;"]
