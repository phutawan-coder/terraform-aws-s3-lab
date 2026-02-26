resource "aws_iam_user" "user" {
  name = "user-s3"
}

resource "aws_iam_role" "s3" {
  name = "s3-role"
  assume_role_policy = jsonencode({
    Version : "2012-10-17"
    Statement : [{
      Effect : "Allow"
      Action : "sts:AssumeRole"
      Principal : {
        Service : "ec2.amazonaws.com"
      }
    }]
  })

  tags = {
    Name = "s3-role"
  }
}

resource "aws_iam_instance_profile" "profile" {
  name = "db-profile"
  role = aws_iam_role.s3.name
}

resource "aws_iam_policy" "policy" {
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "ssm:DescribeAssociation",
          "ssm:GetDeployablePatchSnapshotForInstance",
          "ssm:GetDocument",
          "ssm:DescribeDocument",
          "ssm:GetManifest",
          "ssm:GetParameter",
          "ssm:GetParameters",
          "ssm:ListAssociations",
          "ssm:ListInstanceAssociations",
          "ssm:PutInventory",
          "ssm:PutComplianceItems",
          "ssm:PutConfigurePackageResult",
          "ssm:UpdateAssociationStatus",
          "ssm:UpdateInstanceAssociationStatus",
          "ssm:UpdateInstanceInformation",
          "ssmmessages:CreateControlChannel",
          "ssmmessages:CreateDataChannel",
          "ssmmessages:OpenControlChannel",
          "ssmmessages:OpenDataChannel",
          "ssmmessages:CreateControlChannel",
          "ssmmessages:CreateDataChannel",
          "ssmmessages:OpenControlChannel",
          "ssmmessages:OpenDataChannel"
        ]
        Resource = "*"
      }
    ]

  })
}

resource "aws_iam_role_policy_attachment" "pa" {
  role       = aws_iam_role.s3.name
  policy_arn = aws_iam_policy.policy.arn
}
