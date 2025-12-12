# my-nginx

Imagen personalizada de Nginx con una página simple. Build y push automático a Docker Hub usando GitHub Actions.

## Descripción

Este proyecto contiene:
- Dockerfile personalizado basado en nginx:stable
- Página web HTML simple
- GitHub Actions workflow para automatizar build y push a Docker Hub

## Uso

La imagen está disponible en Docker Hub como `faaa12/nginx-custom:latest`

```bash
docker pull faaa12/nginx-custom:latest
docker run -d -p 8080:80 faaa12/nginx-custom:latest
```

Abre tu navegador en `http://localhost:8080`

## CI/CD

Cada push a la rama `main` dispara automáticamente:
1. Build de la imagen Docker
2. Push a Docker Hub como `faaa12/nginx-custom:latest`
