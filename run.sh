#!/bin/bash
set -e

# Inicia o MySQL
service mysql start

# Cria banco e importa dados se ainda não existir
if [ ! -d "/var/lib/mysql/dbjov" ]; then
    echo ">> Criando banco de dados..."
    mysql -u root -e "CREATE DATABASE IF NOT EXISTS dbjov;"
    mysql -u root meubanco < /docker-entrypoint-initdb.d/db.sql
fi

# Inicia o Apache (foreground)
apache2-foreground
