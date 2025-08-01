#!/bin/bash

# Update system packages
sudo yum update -y

# Install Apache (httpd)
sudo yum install -y httpd

# Start Apache service
sudo systemctl start httpd

# Enable Apache to start on boot
sudo systemctl enable httpd

# Create a simple index.html file
echo "<html><body><h1>Hello from Apache on AMI!</h1></body></html>" | sudo tee /var/www/html/index.html

# Set permissions for the index.html file
sudo chmod 644 /var/www/html/index.html

# Open firewall port for HTTP traffic (port 80)
sudo firewall-cmd --add-service=http --permanent

# Reload the firewall
sudo firewall-cmd --reload

# Display message with URL to access the webpage
echo "Apache web server installed and configured."
echo "You can access the webpage at http://$(curl -s ifconfig.me)/"
