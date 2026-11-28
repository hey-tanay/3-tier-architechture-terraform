variable "aws_region" {
  description = "AWS region in which the stack will be created."
  type        = string
  default     = "ap-south-1"
}

variable "project_name" {
  description = "Short name used in resource names and tags."
  type        = string
  default     = "tanay-terraform"
}

variable "environment" {
  type    = string
  default = "dev"
}

variable "vpc_cidr" {
  type    = string
  default = "10.20.0.0/16"
}

variable "instance_type" {
  description = "EC2 instance type for the web and app tiers."
  type        = string
  default     = "t3.micro"
}

variable "key_name" {
  description = "Existing EC2 key pair name. Leave empty to use SSM instead of SSH."
  type        = string
  default     = ""
}

variable "admin_cidr" {
  description = "Your public IPv4 CIDR for optional SSH access, e.g. 203.0.113.10/32. Leave empty to disable SSH."
  type        = string
  default     = ""
}

variable "web_min_size" {
  type    = number
  default = 2
}

variable "web_desired_capacity" {
  type    = number
  default = 2
}

variable "web_max_size" {
  type    = number
  default = 4
}

variable "app_min_size" {
  type    = number
  default = 2
}

variable "app_desired_capacity" {
  type    = number
  default = 2
}

variable "app_max_size" {
  type    = number
  default = 4
}

variable "db_name" {
  type    = string
  default = "appdb"
}

variable "db_username" {
  type    = string
  default = "appadmin"
}

variable "db_instance_class" {
  description = "RDS instance class. Choose an eligible class for your region/account."
  type        = string
  default     = "db.t3.micro"
}

variable "db_allocated_storage" {
  type    = number
  default = 20
}

variable "db_max_allocated_storage" {
  type    = number
  default = 100
}

variable "db_password" {
  description = "Database password. Supply securely via TF_VAR_db_password or a secret manager; do not commit it."
  type        = string
  sensitive   = true
  default     = null
}

variable "enable_nat_gateway" {
  description = "Creates one NAT Gateway for private-subnet internet egress. For higher AZ resilience, use one NAT per AZ (additional cost)."
  type        = bool
  default     = true
}

variable "enable_ssh" {
  description = "Allow SSH from admin_cidr to EC2 instances. Prefer SSM Session Manager and leave false."
  type        = bool
  default     = false
}

variable "website_title" {
  type    = string
  default = "Terraform: Infrastructure as Code"
}
