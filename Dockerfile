FROM php:8.1-apache

# Extensión de MySQL para PHP
RUN docker-php-ext-install mysqli pdo pdo_mysql

# Habilitar mod_rewrite para rutas limpias
RUN a2enmod rewrite

# Copiar todo el proyecto
COPY . /var/www/html/

# Permisos correctos
RUN chown -R www-data:www-data /var/www/html/

EXPOSE 80