<!-- 
README.md – Práctica 1.8
Autor: Alejandro López Garrido – 2ºDAW
Descripción: Documento técnico sobre la creación y configuración de un certificado SSL/TLS autofirmado en Apache.
-->

# Práctica 1.4: Creación y Configuración de un Certificado SSL/TLS Autofirmado en Apache

### Módulo: Despliegue de Aplicaciones Web  
📅 **Autor:** Alejandro López Garrido – 2ºDAW  

---

## 📄 Descripción general

<!-- En esta sección explicamos el propósito general de la práctica. -->

En esta práctica se ha realizado la **creación y configuración de un certificado SSL/TLS autofirmado** en un servidor web **Apache**.  
El objetivo es habilitar la comunicación segura (HTTPS) entre el cliente y el servidor, garantizando la confidencialidad de los datos transmitidos.

El proceso se ha hecho mediante **scripts Bash**, los cuales permiten generar el certificado y configurar Apache de forma rápida

---

## ⚙️ Archivos principales

### 1️⃣ `.env`

<!-- Este archivo define variables que usa el script de configuración SSL. -->

Archivo de configuración que contiene las variables necesarias para generar el certificado SSL.  
Ejemplo:

```bash
# Configuramos las variables con los datos que necesita el certificado
OPENSSL_COUNTRY="ES"
OPENSSL_PROVINCE="Almeria"
OPENSSL_LOCALITY="Almeria"
OPENSSL_ORGANIZATION="IES Celia"
OPENSSL_ORGUNIT="Departamento de Informatica"
OPENSSL_COMMON_NAME="practica-https.local"
OPENSSL_EMAIL="admin@iescelia.org"
```

### 2 `.Install_lamp.sh`
```bash
#!/bin/bash 

# -e: Para cuando hay error
# -x: Muestra el comando por pantalla
set -ex

# Actualiza los repositorios
apt update

# Actualizamos los paquetes
apt upgrade -y

# Instalacion Apache
sudo apt install apache2 -y

# Instalamos PHP
sudo apt install php libapache2-mod-php php-mysql -y

# Copiamos el archivo de configuracion de Apache
cp ../conf/000-default.conf /etc/apache2/sites-available

# Activamos el módulo rewrite de Apache
sudo a2enmod rewrite

# Reiniciamos el servicio apache
systemctl restart apache2

# Copiamos nuestro archivo de prueba PHP a var/www/html
cp ../php/index.php /var/www/html
```

### 3 `.setup_selfsigned_certificate.sh`
```bash
#!/bin/bash 

# -e: Para cuando hay error
# -x: Muestra el comando por pantalla
set -ex

# Importamos el archivo de variables
source .env

# Actualiza los repositorios
apt update

# Creamos el certificado autofirmado
sudo openssl req \
  -x509 \
  -nodes \
  -days 365 \
  -newkey rsa:2048 \
  -keyout /etc/ssl/private/apache-selfsigned.key \
  -out /etc/ssl/certs/apache-selfsigned.crt \
  -subj "/C=$OPENSSL_COUNTRY/ST=$OPENSSL_PROVINCE/L=$OPENSSL_LOCALITY/O=$OPENSSL_ORGANIZATION/OU=$OPENSSL_ORGUNIT/CN=$OPENSSL_COMMON_NAME/emailAddress=$OPENSSL_EMAIL"

# Copiamos el archivo de configuración de Apache para SSL
cp ../conf/default-ssl.conf /etc/apache2/sites-available

# Habilitamos el nuevo virtual host SSL
sudo a2ensite default-ssl.conf

# Habilitamos el módulo SSL para Apache
sudo a2enmod ssl

# Reiniciamos el servicio de Apache
systemctl restart apache2
```
### 4 `Capturas del proceso`

> Instalacion Install Lamp
![Install Lamp](images/instalacion-install_lamp.png) 

> Instalacion setup_selfsigned_certificate
![setup_selfsigned_certificate](images/instalacion_certificado.png) 

> Certificado funcionando
![Certificado](images/certificado.png)