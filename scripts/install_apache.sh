#!/bin/bash
# Script to install Apache and create welcome page

# Update system
yum update -y

# Install Apache
yum install -y httpd

# Create custom welcome page
cat > /var/www/html/index.html << 'EOF'
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>LUIT Welcome</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
        }
        .container {
            background: white;
            padding: 50px;
            border-radius: 20px;
            box-shadow: 0 10px 40px rgba(0,0,0,0.3);
            text-align: center;
        }
        h1 {
            color: #667eea;
            font-size: 48px;
            margin-bottom: 20px;
        }
        p {
            color: #666;
            font-size: 20px;
        }
        .badge {
            background: #667eea;
            color: white;
            padding: 10px 20px;
            border-radius: 25px;
            display: inline-block;
            margin-top: 20px;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>🎓 Welcome LUIT Students! 🎓</h1>
        <p>This server is running Apache Web Server</p>
        <p>Deployed with Terraform & Automated Snapshots</p>
        <div class="badge">Server ID: $(curl -s http://169.254.169.254/latest/meta-data/instance-id)</div>
        <p style="margin-top: 20px; font-size: 14px; color: #999;">
            Snapshot Created: $(date)
        </p>
    </div>
</body>
</html>
EOF

# Start Apache and enable it to start on boot
systemctl start httpd
systemctl enable httpd

# Allow HTTP through firewall (if firewalld is running)
if systemctl is-active --quiet firewalld; then
    firewall-cmd --permanent --add-service=http
    firewall-cmd --reload
fi

# Create a marker file to confirm installation
echo "Apache installed successfully on $(date)" > /var/log/apache_install.log
echo "Welcome LUIT Students page deployed" >> /var/log/apache_install.log