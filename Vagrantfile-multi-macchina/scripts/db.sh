#!/bin/bash
sudo apt update
sudo apt install -y mysql-server 

DB_NAME="web_server"
DB_USER="web_user"
DB_PASS="web_password"
DB_CONNECTION="10.10.20.10"

sudo mysql -u root << EOF
CREATE USER '${DB_USER}'@'${DB_CONNECTION}' IDENTIFIED BY '${DB_PASS}';
CREATE DATABASE IF NOT EXISTS ${DB_NAME};
GRANT SELECT, INSERT, UPDATE, DELETE ON ${DB_NAME}.* TO '${DB_USER}'@'${DB_CONNECTION}';
FLUSH PRIVILEGES;

USE ${DB_NAME};

CREATE TABLE IF NOT EXISTS utenti (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE
);

INSERT INTO utenti (nome, email) VALUES
('Mario Rossi', 'mario.rossi@example.com'),
('Luca Bianchi', 'luca.bianchi@example.com'),
('Giulia Verdi', 'giulia.verdi@example.com');
EOF


sudo sed -i "s/^bind-address\s*=.*/bind-address = 0.0.0.0/" /etc/mysql/mysql.conf.d/mysqld.cnf

sudo systemctl restart mysql
