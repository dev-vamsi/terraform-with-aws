provider "aws" {
  region = "us-west-2"
}

resource "aws_iam_user" "captain-america" {
  name = "captain-america"
  tags = {
    "Department" : "Avengers"
  }
}

resource "aws_iam_policy" "avengers-policy" {
  name        = "avengers-policy"
  description = "Policy for Avengers team"
  policy = jsonencode({
    Version = "2012-10-17",
    Statement = [
      {
        Action   = ["s3:ListBucket"],
        Effect   = "Allow",
        Resource = "*"
      }
    ]
  })
}

resource "aws_iam_user_policy_attachment" "attach-avengers-policy" {
  user       = aws_iam_user.captain-america.name
  policy_arn = aws_iam_policy.avengers-policy.arn
}
