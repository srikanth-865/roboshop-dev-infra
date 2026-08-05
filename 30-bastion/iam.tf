resource "aws_iam_role" "bastion" {  #we create a new role roboshop/dev/bastion
  name = "${local.common_name}-bastion"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Sid    = ""
        Principal = {
          Service = "ec2.amazonaws.com"
        }
      },
    ]
  })

  tags = merge(
    local.common_tags,
    {
        Name = "${local.common_name}-bastion"
    }
  )
}

resource "aws_iam_role_policy_attachment" "bastion" {  #we attach policy name and arn to our robohop role
  role       = aws_iam_role.bastion.name
  policy_arn = "arn:aws:iam::aws:policy/AdministratorAccess"
}

resource "aws_iam_instance_profile" "bastion" { #we modify in security and attach our role
  name = "${local.common_name}-bastion"
  role = aws_iam_role.bastion.name
}