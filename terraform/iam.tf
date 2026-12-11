resource "aws_iam_role" "ansible_role" {
  name = "ansible_role"
  assume_role_policy = jsonencode(
        {
        "Version": "2012-10-17",
        "Statement": [
            {
                "Effect": "Allow",
                "Principal": {
                    "Service": "ec2.amazonaws.com"
                },
                "Action": [
                    "sts:AssumeRole"
                ]
            }
        ]
    }
  )
}

resource "aws_iam_role_policy_attachment" "ansible" {
  role = aws_iam_role.ansible_role.name
  policy_arn = local.iam_policy_arn
}

resource "aws_iam_instance_profile" "ansible_controller" {
  name = "ansible_controller"
  role = aws_iam_role.ansible_role.name
}