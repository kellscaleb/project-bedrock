# --------------------------------------------------
# READ-ONLY IAM USER
# --------------------------------------------------

resource "aws_iam_user" "readonly" {
  name = var.readonly_user_name

  tags = {
    Project = var.project_name
    Purpose = "Read-only project inspection"
  }
}

resource "aws_iam_user_policy_attachment" "readonly" {
  user       = aws_iam_user.readonly.name
  policy_arn = "arn:aws:iam::aws:policy/ReadOnlyAccess"
}


# --------------------------------------------------
# GITHUB ACTIONS OIDC PROVIDER
# --------------------------------------------------

resource "aws_iam_openid_connect_provider" "github" {
  url = "https://token.actions.githubusercontent.com"

  client_id_list = [
    "sts.amazonaws.com"
  ]

  tags = {
    Name    = "${var.project_name}-github-oidc"
    Project = var.project_name
  }
}


# --------------------------------------------------
# GITHUB ACTIONS IAM ROLE
# --------------------------------------------------

resource "aws_iam_role" "github_actions" {
  name = var.github_actions_role_name

  assume_role_policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Effect = "Allow"

        Principal = {
          Federated = aws_iam_openid_connect_provider.github.arn
        }

        Action = "sts:AssumeRoleWithWebIdentity"

        Condition = {
          StringEquals = {
            "token.actions.githubusercontent.com:aud" = "sts.amazonaws.com"
            "token.actions.githubusercontent.com:sub" = "repo:${var.github_repo}:ref:refs/heads/${var.github_branch}"
          }
        }
      }
    ]
  })

  tags = {
    Project = var.project_name
    Purpose = "GitHub Actions deployment"
  }
}


# --------------------------------------------------
# GITHUB ACTIONS PERMISSIONS
# --------------------------------------------------

resource "aws_iam_role_policy_attachment" "github_actions" {
  role       = aws_iam_role.github_actions.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonEKSClusterPolicy"
}
