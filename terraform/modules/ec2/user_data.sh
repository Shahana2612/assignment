#!/bin/bash
yum update -y
yum install -y httpd awscli
echo "Hello World from private EC2!" > /var/www/html/index.html
systemctl enable httpd
systemctl start httpd
