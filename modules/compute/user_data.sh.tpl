#!/bin/bash
set -euxo pipefail

apt-get update -y
apt-get install -y nginx curl

# Fetch instance metadata securely via IMDSv2
TOKEN=$(curl -sS -X PUT "http://169.254.169.254/latest/api/token" -H "X-aws-ec2-metadata-token-ttl-seconds: 21600")
INSTANCE_ID=$(curl -sS -H "X-aws-ec2-metadata-token: $TOKEN" http://169.254.169.254/latest/meta-data/instance-id || echo "unknown")
AZ=$(curl -sS -H "X-aws-ec2-metadata-token: $TOKEN" http://169.254.169.254/latest/meta-data/placement/availability-zone || echo "unknown")

cat <<EOF > /var/www/html/index.html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>AWS Infrastructure Automation | Terraform &amp; GitHub Actions</title>
  <style>
    body {
      font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif;
      background: #0f172a;
      color: #f8fafc;
      display: flex;
      justify-content: center;
      align-items: center;
      min-height: 100vh;
      margin: 0;
    }
    .card {
      background: #1e293b;
      border: 1px solid #334155;
      border-radius: 12px;
      padding: 2rem 2.5rem;
      max-width: 540px;
      box-shadow: 0 20px 25px -5px rgba(0,0,0,0.4);
    }
    .badge {
      display: inline-block;
      background: #059669;
      color: #ecfdf5;
      font-size: 0.8rem;
      font-weight: 600;
      padding: 0.25rem 0.7rem;
      border-radius: 9999px;
      margin-bottom: 1rem;
    }
    h1 { margin: 0 0 0.5rem; font-size: 1.6rem; }
    p { color: #cbd5e1; margin: 0 0 1.25rem; }
    table { width: 100%; border-collapse: collapse; font-size: 0.92rem; }
    td { padding: 0.45rem 0; border-bottom: 1px solid #334155; }
    td:first-child { color: #94a3b8; width: 42%; }
    code { color: #38bdf8; }
  </style>
</head>
<body>
  <div class="card">
    <span class="badge">LIVE &bull; AUTOMATED VIA GITHUB ACTIONS</span>
    <h1>Infrastructure Deployment Successful</h1>
    <p>Provisioned with reusable Terraform modules, remote S3 state locking, and OIDC CI/CD.</p>
    <table>
      <tr><td>Name</td><td><code>${project_name}</code></td></tr>
      <tr><td>Environment</td><td><code>${environment}</code></td></tr>
      <tr><td>Region</td><td><code>${aws_region}</code></td></tr>
      <tr><td>Availability Zone</td><td><code>$AZ</code></td></tr>
      <tr><td>Instance ID</td><td><code>$INSTANCE_ID</code></td></tr>
      <tr><td>S3 Bucket</td><td><code>${s3_bucket_name}</code></td></tr>
    </table>
  </div>
</body>
</html>
EOF

systemctl enable nginx
systemctl restart nginx