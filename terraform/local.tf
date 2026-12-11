locals {
  tags = merge(var.common_tags, {
    Project_name = var.project-name,
    Project_id   = var.project-id
  })

  amiId = data.aws_ami.amazon_linux.id

  MyIP = ["${chomp(data.http.my-ip.response_body)}/32"]

  iam_policy_arn = data.aws_iam_policy.admin_policy.arn
}