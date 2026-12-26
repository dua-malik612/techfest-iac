output "server_ips" {
  value = aws_instance.web[*].public_ip
}

output "website_url" {
  value = "http://${aws_lb.web.dns_name}"
}
