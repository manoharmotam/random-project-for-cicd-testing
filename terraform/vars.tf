variable "project-name" {
  default = "tester-day"
}

variable "project-id" {
  default = 1212
}

variable "common_tags" {
  default = {
    CreatedBy   = "Terraform"
    Environment = "test"
  }
}

variable "master-instance_type" {
  default = "c7i-flex.large"
}

variable "agent-instance_type" {
  default = "t3.micro"
}

variable "user" {
  
}