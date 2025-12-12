# 📋 INSTRUCCIONES PARA COMPLETAR EL LABORATORIO

## ✅ Archivos ya creados

Ya tienes todos estos archivos en tu proyecto:
- ✅ `Dockerfile`
- ✅ `html/index.html`
- ✅ `.dockerignore`
- ✅ `.gitignore`
- ✅ `.github/workflows/docker-publish.yml` (GitHub Actions)
- ✅ `README.md`

---

## 📝 PASOS QUE DEBES COMPLETAR MANUALMENTE

### **PASO 1: Inicializar Git y hacer el primer commit**

Abre la terminal en la carpeta `my-nginx` y ejecuta:

```bash
git init
git add .
git commit -m "Initial commit: Nginx custom image with GitHub Actions"
```

---

### **PASO 2: Conectar con tu repositorio de GitHub**

Ya tienes el repositorio creado en: `https://github.com/FaaaaaAz/my-nginx.git`

Ejecuta estos comandos:

```bash
git remote add origin https://github.com/FaaaaaAz/my-nginx.git
git branch -M main
git push -u origin main
```

Si te pide autenticación:
- Usuario: FaaaaaAz
- Contraseña: usa un **Personal Access Token** (no tu contraseña de GitHub)
  - Ve a GitHub → Settings → Developer settings → Personal access tokens → Generate new token
  - Dale permisos de `repo`
  - Copia el token y úsalo como contraseña

---

### **PASO 3: Crear repositorio en Docker Hub**

1. **Ve a Docker Hub**: https://hub.docker.com/
2. **Login** con tu usuario: `faaa12`
3. **Crea un nuevo repositorio**:
   - Click en "Create Repository"
   - Nombre: `nginx-custom`
   - Visibilidad: Public
   - Click "Create"
   
   Tu repositorio será: `faaa12/nginx-custom`

---

### **PASO 4: Generar Access Token en Docker Hub**

1. En Docker Hub, ve a: **Account Settings → Security**
2. Click en **"New Access Token"**
3. Nombre del token: `github-actions-token`
4. Permisos: Read & Write
5. Click "Generate"
6. **⚠️ IMPORTANTE**: Copia el token ahora (solo se muestra una vez)
   - Guárdalo en un lugar seguro temporalmente

---

### **PASO 5: Agregar Secrets en GitHub**

1. Ve a tu repositorio: https://github.com/FaaaaaAz/my-nginx
2. Click en **Settings** (del repositorio)
3. En el menú lateral: **Secrets and variables → Actions**
4. Click **"New repository secret"**

**Crea estos 2 secrets:**

**Secret 1:**
- Name: `DOCKERHUB_USERNAME`
- Secret: `faaa12`
- Click "Add secret"

**Secret 2:**
- Name: `DOCKERHUB_TOKEN`
- Secret: (pega el token que generaste en Docker Hub)
- Click "Add secret"

---

### **PASO 6: Activar GitHub Actions**

1. En tu repo de GitHub, ve a la pestaña **"Actions"**
2. Si te pide permiso para habilitar workflows, acepta
3. El workflow debería ejecutarse automáticamente al hacer el primer push

Si no se ejecutó automáticamente, haz un pequeño cambio y push:

```bash
# Edita algo en html/index.html y luego:
git add .
git commit -m "Test GitHub Actions workflow"
git push origin main
```

---

### **PASO 7: Verificar que todo funciona**

#### En GitHub Actions:
1. Ve a: https://github.com/FaaaaaAz/my-nginx/actions
2. Deberías ver un workflow ejecutándose o completado
3. Click en el workflow para ver los logs
4. Verifica que todas las etapas estén en verde ✅

#### En Docker Hub:
1. Ve a: https://hub.docker.com/r/faaa12/nginx-custom
2. Deberías ver tu imagen con el tag `latest`
3. La imagen debería aparecer con timestamp reciente

---

### **PASO 8: Probar la imagen localmente (OPCIONAL)**

Si tienes Docker instalado en tu máquina:

```bash
# Login en Docker Hub
docker login -u faaa12
# (usa el token como password)

# Pull de la imagen
docker pull faaa12/nginx-custom:latest

# Ejecutar contenedor
docker run -d --name test-nginx -p 8080:80 faaa12/nginx-custom:latest

# Abre en navegador: http://localhost:8080
```

Para detener y limpiar:

```bash
docker stop test-nginx
docker rm test-nginx
```

---

### **PASO 9: Probar en EC2 (OPCIONAL - AVANZADO)**

Si quieres desplegar en AWS EC2:

#### 9.1 Crear instancia EC2:
1. AWS Console → EC2 → Launch instance
2. **AMI**: Amazon Linux 2 o Ubuntu 22.04
3. **Instance type**: t2.micro o t3.micro (free tier)
4. **Key pair**: Crea una nueva (descarga el .pem)
5. **Security Group**: 
   - SSH (22) desde tu IP
   - HTTP (80) desde 0.0.0.0/0
6. Launch instance

#### 9.2 Conectar a EC2:

```bash
# Windows PowerShell (ajusta la ruta de tu .pem y la IP)
ssh -i "C:\path\to\your-key.pem" ec2-user@<EC2_PUBLIC_IP>
```

#### 9.3 Instalar Docker en EC2 (Amazon Linux 2):

```bash
sudo yum update -y
sudo amazon-linux-extras install docker -y
sudo service docker start
sudo usermod -a -G docker ec2-user
# Cierra sesión y vuelve a conectar para aplicar el grupo
exit
# Conecta de nuevo
ssh -i "C:\path\to\your-key.pem" ec2-user@<EC2_PUBLIC_IP>
```

#### 9.4 Ejecutar tu imagen en EC2:

```bash
# Login en Docker Hub
docker login -u faaa12

# Pull y run
docker pull faaa12/nginx-custom:latest
docker run -d --name nginx-app -p 80:80 faaa12/nginx-custom:latest

# Verifica que esté corriendo
docker ps
```

#### 9.5 Acceder desde navegador:
- Abre: `http://<EC2_PUBLIC_IP>`
- Deberías ver tu página de Nginx

---

## 🎯 RESUMEN DE LO QUE LOGRASTE

✅ **Dockerfile personalizado** con Nginx
✅ **Repositorio en GitHub** con código fuente
✅ **Repositorio en Docker Hub** para la imagen
✅ **GitHub Actions** configurado para CI/CD automático
✅ **Build y push automático** cada vez que haces push a main

---

## 🔄 FLUJO DE TRABAJO (Workflow)

```
1. Haces cambios en html/index.html o Dockerfile
2. git add . && git commit -m "mensaje"
3. git push origin main
4. GitHub Actions automáticamente:
   - Construye la imagen Docker
   - Hace push a faaa12/nginx-custom:latest
5. Tu imagen está actualizada en Docker Hub
6. Puedes hacer docker pull desde cualquier lugar
```

---

## 🚀 MEJORAS OPCIONALES (para después)

Si quieres mejorar el laboratorio:

### Agregar tags por commit SHA:
En `.github/workflows/docker-publish.yml`, modifica la sección `tags`:

```yaml
tags: |
  ${{ secrets.DOCKERHUB_USERNAME }}/nginx-custom:latest
  ${{ secrets.DOCKERHUB_USERNAME }}/nginx-custom:${{ github.sha }}
```

### Agregar escaneo de vulnerabilidades (Trivy):

Agrega este step antes del push:

```yaml
- name: Scan image with Trivy
  uses: aquasecurity/trivy-action@master
  with:
    image-ref: ${{ secrets.DOCKERHUB_USERNAME }}/nginx-custom:latest
    format: 'sarif'
    output: 'trivy-results.sarif'
```

### Soporte multi-arquitectura (ARM + x86):

```yaml
- name: Build and push
  uses: docker/build-push-action@v5
  with:
    context: .
    platforms: linux/amd64,linux/arm64
    push: true
    tags: ${{ secrets.DOCKERHUB_USERNAME }}/nginx-custom:latest
```

---

## 📞 TROUBLESHOOTING

### Error: "No organization found"
- Verifica que los secrets estén bien configurados en GitHub

### Error: "Authentication failed" en Docker Hub
- Regenera el Access Token en Docker Hub
- Actualiza el secret DOCKERHUB_TOKEN en GitHub

### Error: "Remote repository not found"
- Verifica la URL del remote: `git remote -v`
- Debe ser: `https://github.com/FaaaaaAz/my-nginx.git`

### La imagen no aparece en Docker Hub
- Revisa los logs en GitHub Actions
- Verifica que el nombre del repositorio sea exactamente `nginx-custom`

---

## ✅ CHECKLIST FINAL

- [ ] Git inicializado y primer commit hecho
- [ ] Remote de GitHub configurado
- [ ] Push inicial a GitHub completado
- [ ] Repositorio `nginx-custom` creado en Docker Hub
- [ ] Access Token de Docker Hub generado
- [ ] Secrets configurados en GitHub (DOCKERHUB_USERNAME y DOCKERHUB_TOKEN)
- [ ] GitHub Actions ejecutado exitosamente (ver pestaña Actions)
- [ ] Imagen disponible en Docker Hub: https://hub.docker.com/r/faaa12/nginx-custom
- [ ] (Opcional) Imagen probada localmente
- [ ] (Opcional) Imagen desplegada en EC2

---

## 📚 RECURSOS ÚTILES

- **Tu repositorio GitHub**: https://github.com/FaaaaaAz/my-nginx
- **Tu imagen Docker Hub**: https://hub.docker.com/r/faaa12/nginx-custom
- **GitHub Actions docs**: https://docs.github.com/en/actions
- **Docker Hub docs**: https://docs.docker.com/docker-hub/

---

¡Buena suerte con tu laboratorio! 🚀
