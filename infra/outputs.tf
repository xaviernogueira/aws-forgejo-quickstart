output "forgejo_db_instance_endpoint" {
  value       = aws_db_instance.postgres.endpoint
}

output "forgejo_db_instance_adress" {
  value       = aws_db_instance.postgres.address
}

output "forgejo_public_ip" {
  description = "Forgejo server public IP"
  value       = aws_eip.forgejo.public_ip
}

output "forgejo_ssh_command" {
  description = "SSH command to access forgejo server"
  value       = "ssh -i your-key.pem ec2-user@${aws_eip.forgejo.public_ip}"
}

output "forgejo_web_url" {
  description = "Forgejo web interface URL"
  value       = "http://${aws_eip.forgejo.public_ip}:3000"
}

output "rds_internal_endpoint" {
  description = "RDS endpoint for forgejo to connect"
  value       = aws_db_instance.postgres.endpoint
}
