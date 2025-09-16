#!/bin/bash
sudo apt update
sudo apt install -y apache2
sudo apt install -y php libapache2-mod-php php-mysql
sudo apt install -y adminer
sudo a2enconf adminer
sudo systemctl reload apache2
