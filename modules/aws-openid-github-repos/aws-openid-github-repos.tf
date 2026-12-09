locals {
  github_oidc_provider_arn = var.aws_iam_openid_connect_provider_arn != null ? var.aws_iam_openid_connect_provider_arn : aws_iam_openid_connect_provider.github[0].arn
}

resource "aws_iam_openid_connect_provider" "github" {
  count = var.aws_iam_openid_connect_provider_arn == null ? 1 : 0
  url   = "https://token.actions.githubusercontent.com"

  client_id_list = [
    "sts.amazonaws.com",
  ]
}

data "aws_iam_policy_document" "github" {
  statement {
    actions = ["sts:AssumeRoleWithWebIdentity"]

    principals {
      type        = "Federated"
      identifiers = [local.github_oidc_provider_arn]
    }

    condition {
      test     = "StringEquals"
      values   = ["sts.amazonaws.com"]
      variable = "token.actions.githubusercontent.com:aud"
    }

    condition {
      test = "StringLike"
      values = flatten(
        [
          # unless repo override is specified with concrete ref, we shall generate at most two elements:
          # 1. branch ref to allow access on push/merge into branch
          # 2. tag ref to allow access on tag creation
          # If we do not want to limit, then we set both branches and tags to null to allow all refs
          for repo in var.repositories : formatlist("repo:%s:%s", repo, flatten(lookup(var.ref_overrides, repo, concat(
            var.allowed_ref_branches == null ? [] : [format("ref:refs/heads/%s", var.allowed_ref_branches)],
            var.allowed_ref_tags == null ? [] : [format("ref:refs/tags/%s", var.allowed_ref_tags)],
            var.allowed_ref_tags == null && var.allowed_ref_branches == null ? ["*"] : []
          ))))
        ],
      )
      variable = "token.actions.githubusercontent.com:sub"
    }
  }
}

resource "aws_iam_role" "github" {
  name               = var.aws_iam_role_name
  assume_role_policy = data.aws_iam_policy_document.github.json
}

resource "aws_iam_role_policy_attachment" "github_ecr" {
  role       = aws_iam_role.github.name
  policy_arn = var.policy
}
