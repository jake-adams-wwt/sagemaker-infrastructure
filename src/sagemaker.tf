# resource "aws_sagemaker_app" "basic_sagemaker_app" {
#   domain_name = "my-sagemaker-app"
#   app_name    = "my-app"
#   app_type    = "JupyterServer"
#   user_profile_name = "my-sm-profile"
#   tags = {
#     Name = "my-sagemaker-app"
#   }
# }

resource "aws_sagemaker_notebook_instance" "basic_sagemaker_notebook" {
  name          = "my-sagemaker-notebook"
  instance_type = "ml.t2.medium"
  role_arn      = aws_iam_role.sagemaker_notebook_role.arn
  tags = {
    Name = "my-sagemaker-notebook"
  }
  subnet_id = aws_subnet.private_subnet.id
  direct_internet_access = "Disabled"
  security_groups = [aws_security_group.sagemaker_notebook_sg.id]
}

resource "aws_iam_role" "sagemaker_notebook_role" {
  name = "my_sagemaker_notebook_role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "sagemaker.amazonaws.com"
        }
      }
    ]
  })

  tags_all = {
    Name = "my_sagemaker_notebook_role"
  }
}

resource "aws_iam_role_policy_attachment" "sagemaker_notebook_policy_attachment" {
  policy_arn = "arn:aws:iam::aws:policy/AmazonSageMakerFullAccess"
  role       = aws_iam_role.sagemaker_notebook_role.name
}

resource "aws_security_group" "sagemaker_notebook_sg" {
  name        = "sagemaker-notebook-sg"
  description = "SageMaker notebook access"
  vpc_id      = aws_vpc.vpc.id
  # add ingress/egress rules as needed
}
