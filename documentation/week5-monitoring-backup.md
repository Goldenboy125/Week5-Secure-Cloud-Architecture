# Week 5 – Monitoring, Backup and Disaster Recovery

## 1. Monitoring with Amazon CloudWatch

CloudWatch will monitor the health and performance of the production application.

### Proposed alerts

| Alert | Metric | Threshold | Purpose |
|---|---|---|---|
| Unhealthy application targets | ALB UnHealthyHostCount | Greater than 0 | Detect unhealthy application servers |
| High EC2 CPU | CPUUtilization | Above 80% for 5 minutes | Detect high application server usage |
| High database CPU | RDS CPUUtilization | Above 80% for 5 minutes | Detect database performance pressure |

These are proposed production alarms. They have not been deployed because the ALB, EC2 and RDS resources are not running in this lab.

## 2. Dashboard

A CloudWatch dashboard should display:
- Application load balancer request count and healthy targets.
- EC2 CPU utilisation.
- RDS CPU utilisation.
- Database connections.
- Application and database error trends.

## 3. Database backup strategy

Amazon RDS automated backups should be enabled with:
- Seven-day backup retention.
- Encryption at rest.
- Manual snapshots before major upgrades or changes.
- Backup storage protected from unauthorised access.

## 4. Recovery targets

Proposed recovery objectives:

- Recovery Point Objective (RPO): 30 minutes.
- Recovery Time Objective (RTO): 2 hours.

RPO is the maximum acceptable amount of data loss measured in time.
RTO is the target time to restore the service after an outage.

These are design targets, not verified recovery results. Actual RPO depends on the backup and replication configuration.

## 5. Disaster recovery procedure

1. Identify the outage through CloudWatch alerts.
2. Check the health of the load balancer and application servers.
3. Replace unhealthy application instances through Auto Scaling.
4. Check database availability and Multi-AZ failover status.
5. Restore from an appropriate backup if database recovery is necessary.
6. Verify application and database functionality.
7. Record the incident, cause and corrective actions.

## 6. Recovery testing

A production implementation should periodically restore an RDS backup into a separate test database and verify that the application can access the restored data.

No database restore test has been performed in this lab because no RDS instance has been deployed.
