data "aws_secretsmanager_secret" "db_password" {
  name = "demo-dev/db-password"
}

data "aws_ssm_parameter" "api_key" {
  name            = "/demo-dev/api-key"
  with_decryption = false # we only need the ARN
}

data "aws_iam_policy_document" "read_secrets" {
  statement {
    actions   = ["secretsmanager:GetSecretValue"]
    resources = [data.aws_secretsmanager_secret.db_password.arn]
  }
  statement {
    actions   = ["ssm:GetParameters"]
    resources = [data.aws_ssm_parameter.api_key.arn]
  }
  # Add kms:Decrypt on the key if you use a customer-managed KMS key
}

resource "aws_iam_role_policy" "execution_secrets" {
  name   = "read-app-secrets"
  role   = aws_iam_role.execution.id
  policy = data.aws_iam_policy_document.read_secrets.json
}