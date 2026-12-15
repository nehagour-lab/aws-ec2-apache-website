# AWS EC2 Apache Website — Troubleshooting Guide

## 1. SSH Connection Timeout

### Symptom

SSH connection from Windows PowerShell to the EC2 instance times out.

### Possible Causes

- Security Group does not allow SSH from the current public IP.
- EC2 public IPv4 address has changed.
- EC2 instance is not running.
- Public subnet does not have a route to the Internet Gateway.
- Network ACL rules block traffic.
- Local network, VPN, or firewall blocks outbound SSH traffic.

### Diagnostic Commands

From Windows PowerShell:

```powershell
Test-NetConnection YOUR-EC2-PUBLIC-IP -Port 22
```

Check the EC2 instance's current public IPv4 address and Security Group inbound rules in the AWS Console.

### Resolution

Verify that inbound TCP port 22 is permitted from the administrator's current public IP address using a /32 CIDR. Confirm that the instance is running and that the public subnet has a valid Internet Gateway route.

Do not expose SSH to 0.0.0.0/0.

## 2. SSH Permission Denied

### Symptom

The SSH connection returns:

```text
Permission denied (publickey).
```

### Possible Causes

- Incorrect private key.
- Incorrect EC2 username.
- Private key permissions are too permissive.

### Diagnostic and Resolution

For Amazon Linux 2023, the default SSH username is `ec2-user`.

Verify the key file and use:

```powershell
ssh -i ".\CloudOps-Key.pem" ec2-user@YOUR-EC2-PUBLIC-IP
```

## 3. Website Not Accessible

### Symptom

The browser cannot access the website.

### Possible Causes

- Security Group does not allow inbound HTTP traffic.
- Apache is not running.
- EC2 public IPv4 address is incorrect.
- Network routing or Network ACL configuration is incorrect.

### Diagnostic Commands

On EC2:

```bash
sudo systemctl status httpd
sudo ss -lntp | grep ':80'
curl -I http://localhost
```

From Windows PowerShell:

```powershell
Test-NetConnection YOUR-EC2-PUBLIC-IP -Port 80
```

### Resolution

Verify that the Security Group allows inbound TCP port 80 from 0.0.0.0/0 for this public website. Start Apache if it is stopped:

```bash
sudo systemctl start httpd
```

## 4. Apache Service Not Running

### Symptom

The website is unavailable because the Apache service is inactive.

### Diagnostic Command

```bash
sudo systemctl status httpd
```

### Resolution

Start and enable Apache:

```bash
sudo systemctl start httpd
sudo systemctl enable httpd
```

Verify