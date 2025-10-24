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

# Reiniciar el servicio de escritura
sudo a2enmod rewrite

# reinicar servicio apache
systemctl restart apache2

#Copiamos nuestro archivo de prueba PHP a var/www/html
cp ../php/index.php /var/www/html