output "website_url" {
  description = "Public website URL through the Application Load Balancer."
  value       = "http://${aws_lb.web.dns_name}"
}

output "alb_dns_name" {
  value = aws_lb.web.dns_name
}

output "vpc_id" {
  value = aws_vpc.main.id
}

output "web_asg_name" {
  value = aws_autoscaling_group.web.name
}

output "app_asg_name" {
  value = aws_autoscaling_group.app.name
}

output "rds_endpoint" {
  value = aws_db_instance.main.address
}

output "rds_generated_password" {
  description = "Generated password when db_password is not set. Treat as secret; Terraform state also contains secrets."
  value       = var.db_password == null ? random_password.db[0].result : null
  sensitive   = true
}
