# source: https://developer.hashicorp.com/terraform/tutorials/applications/datadog-provider

data "aws_secretsmanager_secret" "datadog_api_key" {
  arn = "arn:aws:secretsmanager:${var.aws_region}:${var.aws_account}:secret:datadog-api-key"
}

data "aws_secretsmanager_secret_version" "datadog_api_key_latest" {
  secret_id = data.aws_secretsmanager_secret.datadog_api_key.id
}

resource "helm_release" "datadog" {
  name       = "datadog-agent"
  chart      = "datadog"
  repository = "https://helm.datadoghq.com"
  namespace = "datadog"

  set_sensitive {
    name  = "datadog.apiKey"
    value = data.aws_secretsmanager_secret_version.datadog_api_key_latest.secret_string
  }
}
