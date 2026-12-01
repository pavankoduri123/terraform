#!/bin/bash
set -euxo pipefail
export DEBIAN_FRONTEND=noninteractive
apt-get update -y
apt-get install -y openjdk-17-jre-headless tomcat9 netcat-openbsd
mkdir -p /var/lib/tomcat9/webapps/ROOT
cat > /var/lib/tomcat9/webapps/ROOT/index.jsp <<'JSP'
<html><head><title>Application tier</title></head>
<body><h1>Application Tier - Tomcat</h1>
<p>The request reached Tomcat through Nginx on the web tier.</p></body></html>
JSP
chown -R tomcat:tomcat /var/lib/tomcat9/webapps/ROOT
systemctl enable --now tomcat9
