# Tanay — Highly Available 3-Tier AWS Architecture with Terraform

## Architecture
- VPC with two Availability Zones
- Public subnets: internet-facing Application Load Balancer
- Private subnets: web and application EC2 Auto Scaling Groups
- Isolated data subnets: Multi-AZ Amazon RDS for MySQL
- One NAT Gateway (cost-conscious default) for private-tier outbound updates
- Security groups enforce ALB → web → app → database tier boundaries
- EC2 Systems Manager role is attached; SSH is disabled by default
- Apache user-data installs a polished Terraform landing page

## Files
The requested Terraform files are separated by responsibility. `outputs.tf` and `terraform.tfvars.example` are also included.

## Deploy
1. Install Terraform and configure AWS credentials using an IAM role or AWS CLI profile. Do not place access keys in `.tf` files.
2. Copy `terraform.tfvars.example` to `terraform.tfvars` and edit values as needed.
3. Review and deploy:

```bash
terraform init
terraform fmt -recursive
terraform validate
terraform plan
terraform apply
```

4. Open the `website_url` output after the load balancer target health checks pass.

## Important cost and HA notes
This is a learning/demo configuration, not a free-tier guarantee. ALB, NAT Gateway, Multi-AZ RDS, EC2, EBS, data transfer and CloudWatch monitoring can incur charges. Review the AWS pricing calculator and your account's pricing before applying.

A single NAT Gateway is used to reduce cost, but it is a single-AZ egress dependency. For stronger AZ-level egress resilience, create one NAT Gateway in each AZ and route each private subnet to its same-AZ NAT Gateway (higher cost).

The web and app ASGs each have two instances across two private AZs. In this demo both are initialized with the same Apache page; replace the app launch-template user data with your application server, and configure the web tier to proxy to it before treating this as a production three-tier application.

The RDS database is private and Multi-AZ. The generated DB password is marked sensitive in outputs, but Terraform state can still contain secrets. Use a remote encrypted state backend with locking and restrict state access. For production, use AWS Secrets Manager, deletion protection, a final snapshot, HTTPS with an ACM certificate, and appropriate backups/logging.

`engine_version = "8.0"` and `db.t3.micro` availability depend on the selected region/account. If AWS rejects the chosen engine version or instance class, select an available supported option in that region.
