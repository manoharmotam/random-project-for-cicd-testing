#-----------------------------------------------------
# Set up the key pair for EC2 
#-----------------------------------------------------

resource "tls_private_key" "project-key" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

resource "aws_key_pair" "cicd" {
  key_name   = "${var.project-name}-${var.project-id}-key"
  public_key = tls_private_key.project-key.public_key_openssh
}

resource "local_sensitive_file" "private_key" {
  content         = tls_private_key.project-key.private_key_pem
  file_permission = "0400"
  filename        = "${var.project-name}-${var.project-id}-key.pem"
}

#-----------------------------------------------------
# Create EC2 instances
#-----------------------------------------------------

resource "aws_instance" "ansible-controller" {
  ami                    = local.amiId
  instance_type          = var.agent-instance_type
  vpc_security_group_ids = [aws_security_group.project-sg.id]
  subnet_id              = aws_subnet.public-subnet-1.id
  key_name               = aws_key_pair.cicd.key_name
  user_data_replace_on_change = true
  user_data = templatefile("${path.module}/bootstrap.sh.tftpl", {
    jenkins_ips = [ aws_instance.jenkins-master.private_ip, aws_instance.jenkins-agent.private_ip ]
    file_content = tls_private_key.project-key.private_key_pem
  })

  iam_instance_profile = aws_iam_instance_profile.ansible_controller.name

  tags = merge(local.tags, {
    Name = "ansible-controller",
    Role = "ansible-controller"
  })
  depends_on = [ local_sensitive_file.private_key ]
}

resource "aws_instance" "jenkins-master" {
  ami                    = local.amiId
  instance_type          = var.master-instance_type
  vpc_security_group_ids = [aws_security_group.project-sg.id]
  subnet_id              = aws_subnet.public-subnet-1.id
  key_name               = aws_key_pair.cicd.key_name

  tags = merge(local.tags, {
    Name = "jenkins-master",
    Role = "Jenkins-master"
  })

}

resource "aws_instance" "jenkins-agent" {
  ami                    = local.amiId
  instance_type          = var.agent-instance_type
  vpc_security_group_ids = [aws_security_group.project-sg.id]
  subnet_id              = aws_subnet.public-subnet-1.id
  key_name               = aws_key_pair.cicd.key_name

  tags = merge(local.tags, {
    Name = "jenkins-agent",
    Role = "Jenkins-agent"
  })

}