#!/bin/bash

set -eux

apt-get update -y
apt-get upgrade -y

apt-get install -y nginx

systemctl enable nginx
systemctl start nginx

cat > /var/www/html/index.html <<EOF
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>AWS Two-Tier Architecture</title>

<style>
*{
    margin:0;
    padding:0;
    box-sizing:border-box;
}

body{
    background:#0b1220;
    color:#e5e7eb;
    font-family:Consolas, Monaco, "Courier New", monospace;
    display:flex;
    justify-content:center;
    align-items:center;
    min-height:100vh;
    padding:40px;
}

.container{
    width:900px;
    background:#111827;
    border:1px solid #334155;
    border-radius:12px;
    padding:45px;
    box-shadow:0 20px 40px rgba(0,0,0,.35);
}

h1{
    font-size:2.4rem;
    color:#ffffff;
    margin-bottom:10px;
}

.subtitle{
    color:#94a3b8;
    margin-bottom:30px;
    line-height:1.6;
}

.status{
    display:inline-block;
    color:#22c55e;
    font-weight:bold;
    margin-bottom:35px;
}

.section-title{
    color:#38bdf8;
    margin:25px 0 15px;
    font-weight:bold;
}

.overview{
    background:#0f172a;
    border:1px solid #1e293b;
    border-radius:8px;
    padding:18px;
    margin-bottom:30px;
    line-height:1.8;
    color:#cbd5e1;
}

.item{
    display:flex;
    justify-content:space-between;
    align-items:center;
    padding:12px 0;
    border-bottom:1px solid #1f2937;
}

.item:last-child{
    border-bottom:none;
}

.ok{
    color:#22c55e;
    font-weight:bold;
}

.footer{
    margin-top:40px;
    padding-top:20px;
    border-top:1px solid #334155;
    color:#94a3b8;
    line-height:1.8;
}

.footer strong{
    color:#ffffff;
}

</style>

</head>

<body>

<div class="container">

<h1>AWS Two-Tier Web Application</h1>

<p class="subtitle">
Provisioned with Terraform using a modular Infrastructure as Code (IaC) design.
</p>

<div class="status">
● Infrastructure Status: OPERATIONAL
</div>

<div class="section-title">
Architecture Overview
</div>

<div class="overview">
• Public application tier (Amazon EC2 + NGINX)<br>
• Private database tier (Amazon RDS MySQL)<br>
• Public and private subnets across multiple Availability Zones<br>
• Network isolation using Security Groups<br>
• Remote Terraform state stored in Amazon S3
</div>

<div class="section-title">
Infrastructure Components
</div>

<div class="item">
<span>Amazon VPC</span>
<span class="ok">✓ Available</span>
</div>

<div class="item">
<span>Internet Gateway</span>
<span class="ok">✓ Attached</span>
</div>

<div class="item">
<span>Public Subnets</span>
<span class="ok">✓ 2 Configured</span>
</div>

<div class="item">
<span>Private Subnets</span>
<span class="ok">✓ 2 Configured</span>
</div>

<div class="item">
<span>NAT Gateway</span>
<span class="ok">✓ Available</span>
</div>

<div class="item">
<span>Ubuntu EC2 Instance</span>
<span class="ok">✓ Running</span>
</div>

<div class="item">
<span>NGINX Web Server</span>
<span class="ok">✓ Healthy</span>
</div>

<div class="item">
<span>Amazon RDS MySQL</span>
<span class="ok">✓ Private</span>
</div>

<div class="item">
<span>Remote State Backend</span>
<span class="ok">✓ Amazon S3</span>
</div>

<div class="footer">
<strong>Built by Anthony Ajibola-Ajo</strong><br>
Cloud & DevOps Engineer
</div>

</div>

</body>
</html>
EOF