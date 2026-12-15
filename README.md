# AWS EC2 Apache Website Deployment

## Project Overview

This project demonstrates how to deploy and host a simple static website on an Amazon EC2 instance using AWS networking and security services.

The infrastructure was created manually through the AWS Management Console. An Amazon Linux 2023 EC2 instance was launched inside a custom VPC and public subnet. Apache HTTP Server was installed and configured to serve a custom HTML homepage over HTTP.

This is a foundational AWS cloud engineering project designed to demonstrate practical knowledge of compute, networking, security, Linux administration, and basic web server deployment.

## Architecture

The project uses the following architecture:

```text
                         Internet
                            |
                            |
                    Internet Gateway
                            |
                            |
                       Public Route
                         Table
                            |
                            |
                    Public Subnet
                      10.0.1.0/24
                            |
                            |
                    EC2 Instance
                   Amazon Linux 2023
                       t3.micro
                            |
                            |
                    Apache HTTP Server
                            |
                            |
                     Static Website
```

### Architecture Diagram

![AWS EC2 Apache Architecture](docs/screenshots/Architecture.png)

## AWS Services Used

| AWS Service | Purpose |
|---|---|
| Amazon VPC | Created an isolated virtual network |
| Public Subnet | Hosted the EC2 instance |
| Internet Gateway | Enabled internet connectivity |
| Route Table | Routed internet-bound traffic |
| Security Group | Controlled inbound and outbound traffic |
| Amazon EC2 | Hosted the web server |
| Amazon Linux 2023 | Operating system for the EC2 instance |
| Apache HTTP Server | Served the website |

## Infrastructure Configuration

| Resource | Configuration |
|---|---|
| Region | us-east-1 (N. Virginia) |
| VPC Name | CloudOps-VPC |
| VPC CIDR | 10.0.0.0/16 |
| Subnet Name | CloudOps-Public-Subnet |
| Subnet CIDR | 10.0.1.0/24 |
| Internet Gateway | CloudOps-IGW |
| Route Table | CloudOps-Public-RT |
| Security Group | CloudOps-Web-SG |
| EC2 Instance | CloudOps-Web-Server |
| Instance Type | t3.micro |
| Operating System | Amazon Linux 2023 |
| Storage | 8 GiB gp3 |
| Web Server | Apache HTTP Server |

## Network and Security Configuration

### VPC and Subnet

A custom VPC was created with CIDR block `10.0.0.0/16`.

A public subnet with CIDR block `10.0.1.0/24` was created inside the VPC. Auto-assign public IPv4 was enabled for the subnet.

### Internet Gateway and Routing

An Internet Gateway was attached to the custom VPC.

The public route table was configured with the following routes:

| Destination | Target |
|---|---|
| 10.0.0.0/16 | local |
| 0.0.0.0/0 | Internet Gateway |

The public subnet was explicitly associated with this route table.

### Security Group

The EC2 security group was configured with the following inbound rules:

| Protocol | Port | Source | Purpose |
|---|---|---|---|
| TCP | 22 | Administrator public IP (/32) | SSH administration |
| TCP | 80 | 0.0.0.0/0 | Public HTTP access |

SSH access was restricted to the administrator's public IP address rather than being exposed to all internet users.

## Implementation Steps

### 1. Create the AWS Network Infrastructure

Created a custom VPC, public subnet, Internet Gateway, and public route table.

### 2. Configure Security

Created a security group allowing SSH access from the administrator's IP and HTTP access from the internet.

### 3. Launch EC2 Instance

Launched an Amazon Linux 2023 EC2 instance using the `t3.micro` instance type and an 8 GiB gp3 root volume.

### 4. Connect to EC2 Using SSH

Connected to the EC2 instance from Windows PowerShell using the downloaded private key.

Example:

```powershell
ssh -i ".\CloudOps-Key.pem" ec2-user@YOUR-EC2-PUBLIC-IP
```

### 5. Install Apache

Executed the following commands on the EC2 instance:

```bash
sudo dnf update -y
sudo dnf install httpd -y
```

### 6. Start and Enable Apache

```bash
sudo systemctl start httpd
sudo systemctl enable httpd
sudo systemctl status httpd
```

### 7. Deploy the Website

Created a simple HTML homepage:

```bash
echo '<h1>Hello from my AWS EC2 server!</h1>' | sudo tee /var/www/html/index.html
```

The website became accessible through the EC2 instance's public IPv4 address.

## Screenshots and Implementation Evidence

### VPC and Subnet

![VPC and Subnet](docs/screenshots/vpc-subnet.png)

### Route Table

![Route Table](docs/screenshots/routetable.png)

### Security Group

![Security Group](docs/screenshots/security-group.png)

### EC2 Instance

![EC2 Instance](docs/screenshots/ec2-configuration.png)

### Website Running in Browser

![Website in Browser](docs/screenshots/website-in-browser.png)

## Validation and Testing

The following checks were performed to verify the deployment.

**Apache service status:**

```bash
sudo systemctl is-active httpd
```

Expected result: `active`

**Local HTTP response:**

```bash
curl -I http://localhost
```

Expected result: HTTP `200 OK`.

**Website connectivity from Windows PowerShell:**

```powershell
Test-NetConnection YOUR-EC2-PUBLIC-IP -Port 80
```

Expected result: `TcpTestSucceeded : True`

## Troubleshooting

During implementation, SSH connectivity initially timed out. Connectivity was eventually established and verified.

Useful diagnostic checks include:

- Verify that the EC2 instance is running.
- Verify that the public IPv4 address is correct.
- Verify that the security group allows SSH from the current administrator IP.
- Verify that the public subnet route table has a route to the Internet Gateway.
- Verify Apache is running when HTTP access fails.

Additional troubleshooting details are available in [Troubleshooting Documentation](docs/troubleshooting.md).

## Security Considerations

- SSH access is restricted to a specific administrator IP address.
- HTTP access is publicly available through port 80.
- The EC2 private key is excluded from Git using `.gitignore`.
- AWS credentials and secrets must never be committed to the repository.
- This is a learning environment, not a production-hardened deployment.

## Cost Considerations

AWS resources may incur charges, including EC2 compute, EBS storage, and public IPv4 usage.

Resources should be stopped or terminated when no longer needed, depending on the intended learning activity. Associated storage and other billable resources should also be reviewed.

AWS Budgets provide spending alerts, not a hard spending limit.

## Current Limitations

This implementation uses a single EC2 instance in one Availability Zone and a public subnet.

It does not currently include:

- Application Load Balancer
- Auto Scaling
- Private application subnets
- NAT Gateway or VPC endpoints
- Amazon RDS
- HTTPS/TLS configuration
- Automated CI/CD deployment
- Infrastructure as Code

## Future Improvements

Planned enhancements include:

1. Introduce private subnets and improve network segmentation.
2. Replace direct SSH administration with AWS Systems Manager Session Manager.
3. Implement IAM roles and least-privilege access.
4. Deploy an Application Load Balancer.
5. Configure EC2 Auto Scaling across multiple Availability Zones.
6. Integrate Amazon RDS in private subnets.
7. Implement CloudWatch monitoring, logging, and alarms.
8. Rebuild the infrastructure using Terraform.
9. Implement CI/CD automation.

## Learning Outcomes

Through this project, I gained practical experience with:

- AWS VPC and subnet configuration.
- Internet Gateway and route table configuration.
- Security Group rules and network access control.
- EC2 instance provisioning.
- Linux server administration.
- SSH connectivity from Windows PowerShell.
- Apache installation and configuration.
- Static website deployment and HTTP validation.
- Basic AWS cost and security considerations.

## Repository Structure

```text
aws-ec2-apache-website/
│
├── README.md
├── .gitignore
│
├── docs/
│   ├── architecture.md
│   ├── deployment-runbook.pdf
│   ├── troubleshooting.md
│   └── screenshots/
│       ├── vpc-and-subnet.png
│       ├── routetable.png
│       ├── security-group.png
│       ├── ec2-configuration.png
│       └── website-in-browser.png
│
└── scripts/
    └── deploy-apache.sh
```

---

**Project Status:** Completed — Foundational AWS EC2 Web Hosting Deployment

**Environment:** AWS | Amazon EC2 | Amazon Linux 2023 | Apache | VPC | Windows PowerShell
