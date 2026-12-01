#!/bin/bash
set -e

# Get VM hostname
VM_NAME=$(hostname)

# Update packages
apt-get update -y

# Install Nginx
apt-get install -y nginx

# Create a custom website
cat > /var/www/html/index.html <<EOF
<html>
<head>
    <title>Azure Application Gateway Lab</title>
</head>
<body>
    <h1>Welcome to ${VM_NAME}</h1>
    <h2>Azure Application Gateway Backend Server</h2>
    <p>Nginx is running successfully!</p>
</body>
</html>
EOF

# Enable and start Nginx
systemctl enable nginx
systemctl restart nginx