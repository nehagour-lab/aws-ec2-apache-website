# AWS EC2 Apache Website — Architecture

## 1. Architecture Overview

This project deploys a static website using an Amazon EC2 instance running Amazon Linux 2023 and Apache HTTP Server.

The EC2 instance is hosted inside a custom Amazon VPC and public subnet. An Internet Gateway and route table provide internet connectivity, while a Security Group controls access to the instance.

## 2. Network Architecture

| Component | Configuration | Purpose |
|---|---|---|
| VPC | 10.0.0.0/16 | Isolated AWS network |
| Public Subnet | 10.0.1.0/24 | Hosts EC2 |
| Internet Gateway | CloudOps-IGW | Internet connectivity |
| Route Table | CloudOps-Public-RT | Routes external traffic |
| Security Group | CloudOps-Web-SG | Controls network access |
| EC2 | t3.micro | Hosts Apache |

## 3. Traffic Flow

### Incoming HTTP Traffic

A browser sends an HTTP request to the EC2 instance's public IPv4 address on TCP port 80. The Internet Gateway provides the internet connectivity path, and the Security Group permits inbound HTTP traffic. The request reaches Apache, which serves the HTML homepage.

### Administrative SSH Access

An administrator connects to the EC2 instance using SSH over TCP port 22. The Security Group restricts this access to the administrator's public IP address.

## 4. Route Table Configuration

| Destination | Target |
|---|---|
| 10.0.0.0/16 | local |
| 0.0.0.0/0 | CloudOps-IGW |

The local route enables communication within the VPC. The default route directs internet-bound traffic through the Internet Gateway.

## 5. Security Group Rules

| Direction | Protocol | Port | Source/Destination |
|---|---|---|---|
| Inbound | TCP | 22 | Administrator public IP (/32) |
| Inbound | TCP | 80 | 0.0.0.0/0 |
| Outbound | All | All | 0.0.0.0/0 |

Security Groups are stateful, meaning response traffic for permitted connections is automatically allowed.

## 6. Availability and Limitations

The current deployment uses one EC2 instance in one Availability Zone. It does not provide automatic failover or high availability.

The instance is directly accessible through a public IPv4 address. A production-oriented evolution would introduce private subnets, an Application Load Balancer, multiple Availability Zones, managed administration, and appropriate monitoring.

## 7. Architecture Evidence

Refer to the screenshots in `screenshots/` and the project overview in the repository README.

