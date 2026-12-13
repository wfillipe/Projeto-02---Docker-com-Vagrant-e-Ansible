# Wilson Fillipe - Matricula: 20253180021
FROM nginx:stable

RUN apt-get update && \
    apt-get install -y --no-install-recommends iputils-ping curl && \
    rm -rf /var/lib/apt/lists/*

# O bloco stream faz o encaminhamento TCP (camada 4).
RUN printf '%s\n' \
    'events {' \
    '    worker_connections 1024;' \
    '}' \
    'stream {' \
    '    upstream wordpress_backend {' \
    '        server webserver:80;' \
    '    }' \
    '    server {' \
    '        listen 8080;' \
    '        proxy_pass wordpress_backend;' \
    '    }' \
    '}' > /etc/nginx/nginx.conf

EXPOSE 8080/tcp
