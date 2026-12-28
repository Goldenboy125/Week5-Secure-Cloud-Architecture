# Week 5 Final Report
## Design a Highly Available and Secure Cloud Application Architecture

### 1. Introduction

This project designs a secure and highly available AWS architecture for a financial services web application. The design separates public access, application processing and database storage into different network tiers.

### 2. Architecture and services

The project uses AWS in the eu-north-1 (Stockholm) region.

The VPC uses CIDR 10.0.0.0/16 and contains six subnets across two Availability Zones:

- Two public subnets for the proposed Application Load Balancer.
- Two private application subnets for EC2 application servers.
- Two private database subnets for Amazon RDS.

The proposed traffic flow is:

Internet → Application Load Balancer → Private EC2 application servers → Private Amazon RDS database.

### 3. Availability and scalability

Two Availability Zones provide network-level redundancy.

The proposed production design uses:
- Application Load Balancer health checks.
- EC2 Auto Scaling across both Availability Zones.
- Amazon RDS Multi-AZ for database failover.
- Automated database backups.

These production services are part of the design but have not been deployed in this cost-conscious lab.

### 4. Security and access control

Three security groups have been deployed:

- ALB: permits inbound HTTP and HTTPS.
- Application: permits inbound HTTP only from the ALB security group.
- Database: permits inbound MySQL traffic only from the application security group.

The application and database subnets do not automatically assign public IP addresses. The private route tables have no direct internet gateway route.

The proposed production design uses least-privilege IAM roles, AWS Systems Manager Session Manager for administration, encryption at rest and TLS for data in transit.

### 5. Monitoring and incident response

Amazon CloudWatch is proposed for monitoring application and database health.

Three proposed alerts cover:
- Unhealthy load balancer targets.
- High EC2 CPU utilization.
- High RDS CPU utilization.

The incident response procedure includes investigating alerts, checking service health, restoring failed capacity and recording incidents.

### 6. Backup and disaster recovery

The proposed RDS backup retention period is seven days.

Recovery objectives:
- RPO: 30 minutes.
- RTO: 2 hours.

A production implementation must test database restoration regularly. No database restore test was performed in this lab because no RDS database was deployed.

### 7. Cost management

The illustrative compute baseline is approximately $40.58 per month, before additional services and storage charges.

Cost controls include right-sizing, Auto Scaling, log retention, spending monitoring and avoiding unnecessary NAT Gateway charges.

### 8. Deployment evidence and limitations

Terraform successfully deployed:
- One VPC.
- Six subnets across two Availability Zones.
- One Internet Gateway.
- Three route tables.
- Six route table associations.
- Three security groups.

Terraform state and AWS CLI verification confirmed the deployed resources.

The ALB, EC2 instances, RDS database, CloudWatch alarms and backup restoration were documented as proposed production components, not completed deployments.

A NAT Gateway was intentionally omitted to avoid ongoing charges. Private application subnets therefore do not have general outbound internet access.

### 9. Conclusion

The project demonstrates the network foundation and security boundaries for a highly available AWS application.

The deployed infrastructure provides a practical Terraform-based foundation. Additional production services, monitoring alarms and recovery testing would be required before the architecture could be considered a fully operational production environment.
