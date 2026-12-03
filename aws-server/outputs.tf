# Printed after "terraform apply" finishes.

output "public_ip" {
  description = "The server's public IP address."
  value       = aws_instance.web.public_ip
}

output "website" {
  description = "Open this in your browser (wait 2-3 minutes after apply)."
  value       = "http://${aws_instance.web.public_ip}"
}

output "ssh_command" {
  description = "Copy and paste this to log in to the server."
  value       = "ssh -i ~/.ssh/infra-lab ubuntu@${aws_instance.web.public_ip}"
}
