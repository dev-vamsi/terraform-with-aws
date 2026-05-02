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

# Generate access keys for the IAM user
resource "aws_iam_access_key" "captain_key" {
  user = aws_iam_user.captain-america.name
}

# Outputs (sensitive) for the created keys
output "captain_access_key_id" {
  description = "Access‑key ID for captain‑america"
  value       = aws_iam_access_key.captain_key.id
  sensitive   = true
}

output "captain_secret_access_key" {
  description = "Secret access key for captain‑america"
  value       = aws_iam_access_key.captain_key.secret
  sensitive   = true
}
