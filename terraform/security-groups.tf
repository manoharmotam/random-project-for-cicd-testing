#-----------------------------------------------------
# Security Grooups with following ingress rules.
#   1. SSH(Port: 22) -> Only from your IP
#   2. Jenkins UI(Port: 8080) -> Only from your IP
#   3. Jenkins Agent (Port 50000)-> Only from your IP
#-----------------------------------------------------

resource "aws_security_group" "common-ssh" {
  name        = "my-custom-sg"
  vpc_id      = aws_vpc.tester-day.id
  description = "SG group created to access from my IP"

  ingress {
    description = "SSH access from my port"
    protocol    = "TCP"
    from_port   = 22
    to_port     = 22
    cidr_blocks = local.MyIP
  }

  egress {
    description = "Allow all traffic"
    protocol    = "-1"
    from_port   = 0
    to_port     = 0
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = local.tags
}

resource "aws_security_group" "project-sg" {
  name   = "testers-sg"
  vpc_id = aws_vpc.tester-day.id

  ingress {
    description     = "Allow access from my-custom-sg"
    protocol        = "TCP"
    from_port       = 22
    to_port         = 22
    security_groups = [aws_security_group.common-ssh.id]
  }

  ingress {
    description     = "Allow 8080 from my-custom-sg"
    protocol        = "TCP"
    from_port       = 8080
    to_port         = 8080
    security_groups = [aws_security_group.common-ssh.id]
  }

  ingress {
    description = "Allow access within vpc"
    protocol    = "TCP"
    from_port   = 50000
    to_port     = 50000
    cidr_blocks = [aws_vpc.tester-day.cidr_block]
  }

  ingress {
    protocol  = "-1"
    from_port = 0
    to_port   = 0
    self      = true
  }

  egress {
    description = "Allow all traffic"
    protocol    = "-1"
    from_port   = 0
    to_port     = 0
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = local.tags
}
