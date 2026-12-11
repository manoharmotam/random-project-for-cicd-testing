output "ansible-controller-public-ip" {
  value = aws_instance.ansible-controller.public_ip
}

output "jenkins-master-public-ip" {
  value = aws_instance.jenkins-master.public_ip
}

output "jenkins-agent-public-ip" {
  value = aws_instance.jenkins-agent.public_ip
}

output "jenkins-url" {
  value = "http://${aws_instance.jenkins-master.public_ip}:8080"
}

output "ssh_commands" {
  value = {
    ansible_server = "ssh -i ${var.project-name}-${var.project-id}-key.pem ${var.user}@${aws_instance.ansible-controller.public_ip}"
    jenkins-master = "ssh -i ${var.project-name}-${var.project-id}-key.pem ${var.user}@${aws_instance.jenkins-master.public_ip}"
    jenkins-agent  = "ssh -i ${var.project-name}-${var.project-id}-key.pem ${var.user}@${aws_instance.jenkins-agent.public_ip}"
  }
}