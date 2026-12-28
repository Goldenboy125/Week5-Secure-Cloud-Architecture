# Week 5 – AWS Cost Estimate and Optimization

## 1. Region and assumptions

- AWS Region: eu-north-1 (Stockholm)
- Estimated month: 730 hours
- Pricing model: On-demand
- Workload: Small customer-facing application
- Currency: USD

## 2. Illustrative monthly cost estimate

| AWS service | Configuration | Estimated monthly cost |
|---|---|---:|
| EC2 | 2 x t3.micro | $15.76 |
| Amazon RDS | 1 x db.t3.micro Multi-AZ | $24.82 |
| Application Load Balancer | One load balancer | Additional charge |
| EBS storage | Application server disks | Additional charge |
| RDS storage and backups | Encrypted database storage | Additional charge |
| CloudWatch | Metrics, alarms and logs | Depends on usage |
| Data transfer | Internet traffic | Depends on usage |
| NAT Gateway | Not deployed | $0 |

Baseline compute subtotal: approximately $40.58/month.

This is not the complete monthly bill. The final amount will be higher after load balancing, storage, backup, monitoring and data transfer charges are included. Prices are estimates and should be checked using the AWS Pricing Calculator.

## 3. Main cost drivers

1. EC2 instance running hours.
2. RDS database instance hours and storage.
3. Application Load Balancer running hours and processed traffic.
4. NAT Gateway hourly and data-processing charges.
5. CloudWatch logs, custom metrics and alarms.
6. Data transfer and backup storage.

## 4. Cost optimization strategies

1. Right-size EC2 and RDS instances according to actual workload.
2. Stop or terminate development resources when they are not needed.
3. Use Auto Scaling to match application capacity to demand.
4. Set appropriate CloudWatch log retention periods.
5. Monitor spending with AWS Budgets and Cost Explorer.
6. Consider Savings Plans or Reserved Instances only when usage is predictable.
7. Avoid unnecessary NAT Gateways and use suitable VPC endpoints where appropriate.

## 5. Availability versus cost

Multi-AZ RDS and application servers across two Availability Zones improve resilience but increase running costs.

A single-AZ database is cheaper but does not provide the same automatic standby and failover capability.

The proposed production design prioritizes availability for financial application data. The lab uses documentation instead of launching paid services continuously.

## 6. Actual lab spending

The Week 5 lab deployed:
- One VPC.
- Six subnets.
- One Internet Gateway.
- Three route tables.
- Six route table associations.
- Three security groups.

No EC2 instances, RDS databases, load balancers or NAT Gateways were launched as part of this lab.

The deployed networking resources generally do not have hourly resource charges, although public IPv4 addresses and data transfer can incur charges when used.
