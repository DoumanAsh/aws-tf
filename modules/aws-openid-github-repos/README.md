# aws-openid-github-repos

Connector between ECR and github repositories to enable you to push image into your ECR repositories declared by [aws-ecr-repos](../aws-ecr-repos) module

## Github OIDC

New repositories might use [immutable subject claims](https://github.blog/changelog/2026-04-23-immutable-subject-claims-for-github-actions-oidc-tokens/) by default.

To verify that you should always check your claim prefix in your repo via `Settings -> Actions -> OIDC`

## Required parameters

| Parameter              | Description |
|------------------------|-------------|
| `repositories`         | List of full repository name that will be allowed to auth. Requires full qualified name `<org|username>[@prefix]/<repo>` |
| `policy`               | IAM policy name to create for your `repositories` |

## Optional parameters

| Parameter              | Description |
|------------------------|-------------|
| `aws_iam_openid_connect_provider_arn`| ARN of existing `aws_iam_openid_connect_provider`. If not specified resource will be created by this module |
| `ref_overrides`        | Map of ref overrides for specific repositories. If provided, will use only specified overrides to permit access to the role |
| `allowed_ref_branches` | Specifies pattern for allowed branches. I.e. your workflow triggered by merge into matching branch. Example: `release/*` |
| `allowed_ref_tags`     | Specifies pattern for allowed tags. I.e. your workflow triggered by creating tag. Example: 1.*.* |
