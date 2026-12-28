# Week 5 – Highly Available and Secure Cloud Architecture

## 1. Cloud provider
- Provider: Amazon Web Services (AWS)
- Region: Europe (Stockholm), eu-north-1
- Availability Zones: eu-north-1a and eu-north-1b

## 2. Network architecture

VPC CIDR: 10.0.0.0/16

| Subnet | CIDR | Availability Zone | Purpose |
|---|---|---|---|
| Public 1 | 10.0.1.0/24 | eu-north-1a | Load balancer |
| Public 2 | 10.0.2.0/24 | eu-north-1b | Load balancer |
| App 1 | 10.0.11.0/24 | eu-north-1a | Application servers |
| App 2 | 10.0.12.0/24 | eu-north-1b | Application servers |
| Database 1 | 10.0.21.0/24 | eu-north-1a | Database |
| Database 2 | 10.0.22.0/24 | eu-north-1b | Database |

## 3. Proposed production traffic flow

Internet users
    |
Application Load Balancer (public subnets)
    |
Application servers (private app subnets)
    |
Amazon RDS (private database subnets)

The ALB distributes incoming requests between healthy application servers.
The application servers communicate with the database using MySQL port 3306.

## 4. Security controls

- ALB security group permits HTTP 80 and HTTPS 443.
- Application security group permits HTTP 80 only from the ALB security group.
- Database security group permits MySQL 3306 only from the application security group.
- Application and database subnets do not have public IP assignment enabled.
- Database subnets have no direct internet route.
- Production database storage should use encryption at rest.
- Application and database communication should use TLS where supported.
- Administrative access should use AWS Systems Manager Session Manager and least-privilege IAM roles.

## 5. Availability and recovery design

- Two Availability Zones provide infrastructure redundancy.
- An Application Load Balancer distributes requests across healthy targets.
- An Auto Scaling Group should maintain application capacity and replace unhealthy instances.
- Amazon RDS Multi-AZ should provide database standby and automatic failover.
- Automated database backups and restore testing should support recovery.

## 6. Monitoring and incident response

Proposed CloudWatch alerts:
1. Application Load Balancer unhealthy host count greater than zero.
2. EC2 CPU utilization above 80% for five minutes.
3. RDS CPU utilization above 80% for five minutes.

The operations team should investigate alerts, check service health and logs, restore failed capacity, and document incidents.

## 7. Deployment status and cost decision

The VPC, six subnets, internet gateway, route tables, associations and three security groups have been deployed using Terraform.

The ALB, EC2 application servers and RDS database are documented as the proposed production components; they have not been launched in this lab.

A NAT Gateway has not been deployed to avoid hourly and data-processing charges. Consequently, private application instances currently have no general outbound internet access.

This is a cost-conscious architecture demonstration, not a fully deployed production application.

## Architecture diagram

```mermaid
flowchart TD
    A[Internet users] --> B[Public ALB]
    B --> C[Private App Subnet AZ-a]
    B --> D[Private App Subnet AZ-b]
    C --> E[Private RDS Database]
    D --> E
```

Note: The VPC, subnets and security groups are deployed. ALB, EC2 and RDS are proposed, not deployed.
