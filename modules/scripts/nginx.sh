    sudo apt update -y
    sudo apt install nginx -y
    sudo systemctl enable nginx
    sudo systemctl start nginx
    git clone https://github.com/devopsinsiders/StreamFlix.git
    sudo scp -r StreamFlix/* /var/www/html/
    sudo systemctl restart nginx
    echo "Nginx installation and configuration completed."