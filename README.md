# LMS Monitoring and Logging

Simple monitoring, logging and deployment validation project for an Open edX LMS deployed on AWS.

## Technologies

- AWS EC2
- AWS RDS
- AWS CloudWatch
- Docker
- Tutor
- Open edX

## Monitoring

CloudWatch monitors:

- EC2 CPU utilization
- EC2 network traffic
- RDS CPU utilization
- RDS database connections
- RDS free storage

## Logging

CloudWatch collects EC2 system logs.

Docker logs can be checked with:

```bash
docker logs --tail 50 tutor_local-lms-1
