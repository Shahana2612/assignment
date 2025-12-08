#!/bin/bash
# Update and install required packages
yum update -y
yum install -y httpd awscli

# Create a styled HTML landing page
cat << 'EOF' > /var/www/html/index.html
<!DOCTYPE html>
<html>
<head>
  <title>Welcome to My EC2 App</title>
  <style>
    body {
      background: linear-gradient(to right, #1e3c72, #2a5298);
      color: #fff;
      font-family: Arial, sans-serif;
      text-align: center;
      padding-top: 100px;
    }
    h1 {
      font-size: 3em;
      margin-bottom: 20px;
      color: #ffcc00;
      text-shadow: 2px 2px #000;
    }
    p {
      font-size: 1.5em;
      margin-bottom: 40px;
    }
    .button {
      background-color: #ffcc00;
      color: #1e3c72;
      padding: 15px 30px;
      text-decoration: none;
      font-weight: bold;
      border-radius: 8px;
      box-shadow: 2px 2px 5px #000;
    }
    .button:hover {
      background-color: #fff;
      color: #1e3c72;
    }
  </style>
</head>
<body>
  <h1>Hello World from EC2!</h1>
  <p>This is a sample app deployed using EC2 User Data.</p>
  <a href="https://aws.amazon.com/ec2/" class="button">Learn More</a>
</body>
</html>
EOF

# Enable and start Apache
systemctl enable httpd
systemctl start httpd
    