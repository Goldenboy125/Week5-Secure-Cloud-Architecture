
> **Deployment status:** This is a proposed architecture diagram. The ALB, EC2, RDS, S3, Auto Scaling and CloudWatch components shown are design components, not deployed resources in this lab.
# Week 5 AWS Architecture Diagram

```mermaid
flowchart TB
    U[Customers] -->|HTTPS| ALB

    subgraph AWS["AWS eu-north-1 Region"]
        subgraph VPC["Amazon VPC"]
            IGW[Internet Gateway]

            subgraph AZA["Availability Zone A"]
                PUB_A[Public Subnet]
                APP_A[Private Application Subnet]
                EC2_A[EC2 Application Server A]
                DB_A[Private Database Subnet]
            end

            subgraph AZB["Availability Zone B"]
                PUB_B[Public Subnet]
                APP_B[Private Application Subnet]
                EC2_B[EC2 Application Server B]
                DB_B[Private Database Subnet]
            end

            ALB[Application Load Balancer]
            ASG[EC2 Auto Scaling Group]
            RDS[Amazon RDS Multi-AZ]
            S3[Private Amazon S3 Bucket]
            CW[Amazon CloudWatch]
        end
    end

    U --> IGW
    IGW --> ALB
    ALB --> EC2_A
    ALB --> EC2_B

    ASG -. manages .-> EC2_A
    ASG -. manages .-> EC2_B

    EC2_A --> RDS
    EC2_B --> RDS

    EC2_A --> S3
    EC2_B --> S3

    EC2_A -. metrics and logs .-> CW
    EC2_B -. metrics and logs .-> CW
    ALB -. monitoring .-> CW
    RDS -. monitoring .-> CW
```
