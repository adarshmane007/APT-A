# Output
output "clb_dns_name" {
  value       = aws_elb.clb.dns_name
  description = "Public DNS of Classic Load Balancer"
}