
> **Deployment status:** This document describes the proposed production architecture. In this lab, only the VPC, six subnets, Internet Gateway, route tables, associations and three security groups were deployed using Terraform. Other services are proposed, not deployed.
# Week 5: Highly Available and Secure Cloud Architecture

## 1. Project Overview

This project proposes a secure, highly available and scalable cloud
architecture for a fictional financial services startup.

The solution uses Amazon Web Services (AWS) in the
Europe (Stockholm) region (eu-north-1).

The architecture is designed to protect customer information,
maintain application availability, monitor infrastructure health
and control operational costs.

## 2. Cloud Services Selected

| Requirement | AWS Service | Purpose |
|---|---|---|
| Cloud provider | AWS | Cloud infrastructure |
| Networking | Amazon VPC | Isolated network environment |
| Internet traffic | Internet Gateway | Public internet connectivity |
| Load balancing | Application Load Balancer | Distributes incoming requests |
| Compute | Amazon EC2 | Runs the application |
| Scaling | EC2 Auto Scaling | Adjusts compute capacity |
| Database | Amazon RDS | Stores application data |
| Object storage | Amazon S3 | Stores files and backups |
| Identity management | AWS IAM | Controls permissions |
| Monitoring | Amazon CloudWatch | Collects metrics and logs |
| Encryption | AWS KMS | Manages encryption keys |
| Backup | AWS Backup and RDS backups | Supports recovery |

## 3. Network Architecture

The solution uses one VPC across two Availability Zones.

Each Availability Zone contains:
- One public subnet for the load balancer.
- One private application subnet for EC2.
- One private database subnet for database resources.

The database subnets have no direct route to the internet.

EC2 instances accept application traffic only from the
Application Load Balancer.

Administrative access uses AWS Systems Manager Session Manager
where possible, rather than exposing SSH to the internet.

## 4. Application Request Flow

1. A customer accesses the application over HTTPS.
2. The Application Load Balancer receives the request.
3. The load balancer checks application server health.
4. The request is forwarded to a healthy EC2 instance.
5. The application communicates with Amazon RDS when data is needed.
6. The application returns the response through the load balancer.
7. CloudWatch collects infrastructure metrics and application logs.

## 5. Availability and Scalability

The application servers are distributed across two Availability Zones.

An EC2 Auto Scaling Group maintains the desired number of instances
and replaces unhealthy instances.

The Application Load Balancer distributes requests between healthy
application servers.

Amazon RDS Multi-AZ provides a standby database in another
Availability Zone and supports automatic failover.

Health checks monitor the availability of application instances.

## 6. Security Design

- IAM roles provide least-privilege access.
- Multi-factor authentication protects administrative accounts.
- EC2 instances do not require public IP addresses.
- Database access is restricted to the application security group.
- S3 Block Public Access is enabled.
- Storage and database encryption at rest is enabled.
- HTTPS protects data in transit.
- Secrets are stored in AWS Secrets Manager or Systems Manager
  Parameter Store, not in source code.
- Administrative access uses Systems Manager Session Manager.

## 7. Monitoring and Incident Detection

Amazon CloudWatch monitors:
- EC2 CPU utilization.
- EC2 status check failures.
- Application Load Balancer unhealthy targets.
- RDS CPU utilization and database storage.
- Application errors and logs.

CloudWatch alarms notify administrators when thresholds are exceeded.

## 8. Backup and Recovery

Amazon RDS automated backups and point-in-time recovery protect
database information.

Amazon S3 versioning protects against accidental object changes.

AWS Backup can provide centralized backup management.

Backups should be encrypted and periodically tested through
restoration exercises.

## 9. Cost Management

Cost controls include:
- EC2 Auto Scaling to match compute capacity to demand.
- AWS Budgets to monitor spending.
- S3 lifecycle policies to move older data to cheaper storage.
- Removing unused resources.
- Reviewing CloudWatch log retention.
- Using AWS Cost Explorer to review spending.

Multi-AZ resources improve availability but increase costs.

## 10. Risks and Limitations

- A regional AWS outage could affect the entire application.
- Application bugs can affect both Availability Zones.
- Database corruption may require point-in-time recovery.
- Multi-AZ deployments cost more than single-AZ deployments.
- Backups do not replace disaster recovery testing.
- Incorrect IAM permissions can expose sensitive information.

## 11. Conclusion

The proposed AWS architecture combines availability, scalability,
security, monitoring and cost management.

It provides a suitable foundation for a financial services
application while recognizing the need for regular security reviews,
backup testing and operational monitoring.
