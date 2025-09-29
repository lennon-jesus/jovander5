FROM php:8.2-apache

# Instala extensões necessárias do PHP e MySQL Server
RUN apt-get update && apt-get install -y \
    default-mysql-server \
    default-mysql-client \
    supervisor \
    && docker-php-ext-install mysqli pdo pdo_mysql \
    && rm -rf /var/lib/apt/lists/*

# Habilita o mod_rewrite do Apache
RUN a2enmod rewrite

# Copia a aplicação para o Apache
COPY app/ /var/www/html/

# Copia script inicial do banco
COPY db.sql /docker-entrypoint-initdb.d/

# Copia configuração do Supervisor e script de inicialização
COPY run.sh /run.sh
RUN chmod +x /run.sh

# Expõe a porta do Apache
EXPOSE 80

# Volume para persistir dados do MySQL
VOLUME ["/var/lib/mysql"]

# Comando de inicialização
CMD ["/run.sh"]
