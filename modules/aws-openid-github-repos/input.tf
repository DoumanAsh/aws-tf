variable "aws_iam_openid_connect_provider_arn" {
  description = "Already initialized provider's ARN. If not provided, attempts to initialize provider resource. Defaults to null"
  type        = string
  default     = null
}

variable "repositories" {
  description = "List of github repositories to provide access with specified IAM policy via OpenID federation"
  type        = list(string)
}

variable "policy" {
  type        = string
  description = "ARN of the IAM policy to be used by the federation"
}

variable "aws_iam_role_name" {
  description = "Role name to be created to assume federate access with github"
  type        = string
}

variable "ref_overrides" {
  type        = map(list(string))
  description = "Map of ref overrides for specific repositories. If provided, will use only specified overrides to permit access to the role"
  default     = {}
}

variable "allowed_ref_branches" {
  type        = string
  description = "Specifies pattern for allowed branches. I.e. your workflow triggered by merge into matching branch. Example: release/*"
  default     = null
}

variable "allowed_ref_tags" {
  type        = string
  description = "Specifies pattern for allowed tags. I.e. your workflow triggered by creating tag. Example: 1.*.*"
  default     = null
}
