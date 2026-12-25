# Assignment 02: AWS Nginx Reverse Proxy & Apache Multi-Tier Infrastructure

## Architecture Overview

```text
Internet
   |
   v
[Internet Gateway (IGW)]
   |  (0.0.0.0/0 route in default route table)
   v
[VPC: 10.0.0.0/16] -- [Public Subnet: 10.0.10.0/24 (ap-southeast-1)]
   |
   +--> [Nginx Reverse Proxy / Load Balancer] (HTTPS 443, HTTP 80 -> 301 Redirect)
             |-- Caching (MISS/HIT on /)
             |-- Rate Limiting (limit_req, HTTP 429)
             |-- Custom Error Pages (404, 502, 503)
             +-- Upstream Pool (backend_servers)
                   +--> web-1 (Apache httpd, Primary, port 80)
                   +--> web-2 (Apache httpd, Primary, port 80)
                   +--> web-3 (Apache httpd, Backup, port 80)
cat <<'EOF' > README.md
# Assignment 02: AWS Nginx Reverse Proxy & Apache Multi-Tier Infrastructure

## Architecture Overview

```text
Internet
   |
   v
[Internet Gateway (IGW)]
   |  (0.0.0.0/0 route in default route table)
   v
[VPC: 10.0.0.0/16] -- [Public Subnet: 10.0.10.0/24 (ap-southeast-1)]
   |
   +--> [Nginx Reverse Proxy / Load Balancer] (HTTPS 443, HTTP 80 -> 301 Redirect)
             |-- Caching (MISS/HIT on /)
             |-- Rate Limiting (limit_req, HTTP 429)
             |-- Custom Error Pages (404, 502, 503)
             +-- Upstream Pool (backend_servers)
                   +--> web-1 (Apache httpd, Primary, port 80)
                   +--> web-2 (Apache httpd, Primary, port 80)
                   +--> web-3 (Apache httpd, Backup, port 80)
eof
