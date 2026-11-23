
# --------------------------------------------------
# AWS account information
# --------------------------------------------------

data "aws_caller_identity" "current" {}

data "aws_region" "current" {}

# --------------------------------------------------
# KMS
# --------------------------------------------------

module "kms" {
  source = "../../modules/security/kms"

  name        = "microbank-kms"
  description = "Microbank platform KMS key"

  admin_principals = []

  # ESO receives KMS permissions through its dedicated
  # IAM policy. No direct node-role access is required.
  usage_principals = []

  eks_provisioning_principals = []

  tags = local.common_tags
}

# --------------------------------------------------
# Database credentials in AWS Secrets Manager
# --------------------------------------------------

module "db_secret" {
  source = "../../modules/security/secret_manager"

  name        = "microbank-db-credentials"
  description = "Microbank RDS PostgreSQL credentials"

  kms_key_arn = module.kms.key_arn

  # ESO uses identity-based IAM permissions.
  enable_resource_policy = false
  allowed_principals     = []

  tags = local.common_tags
}

# --------------------------------------------------
# External Secrets Operator IAM policy
# --------------------------------------------------

data "aws_iam_policy_document" "external_secrets" {

  statement {
    sid    = "AllowReadMicrobankSecrets"
    effect = "Allow"

    actions = [
      "secretsmanager:GetSecretValue",
      "secretsmanager:DescribeSecret"
    ]

    resources = [
      "arn:aws:secretsmanager:${data.aws_region.current.region}:${data.aws_caller_identity.current.account_id}:secret:microbank-*"
    ]
  }

  statement {
    sid    = "AllowDecryptMicrobankSecrets"
    effect = "Allow"

    actions = [
      "kms:Decrypt"
    ]

    resources = [
      module.kms.key_arn
    ]
  }
}

resource "aws_iam_policy" "external_secrets" {
  name        = "microbank-external-secrets-policy"
  description = "Allows External Secrets Operator to retrieve Microbank secrets"

  policy = data.aws_iam_policy_document.external_secrets.json

  tags = local.common_tags
}

data "aws_iam_policy_document" "external_dns" {
  statement {
    sid    = "AllowRoute53RecordChanges"
    effect = "Allow"

    actions = [
      "route53:ChangeResourceRecordSets"
    ]

    resources = [
      "arn:aws:route53:::hostedzone/${data.terraform_remote_state.dns.outputs.public_zone_id}"
    ]
  }

  statement {
    sid    = "AllowRoute53ZoneDiscovery"
    effect = "Allow"

    actions = [
      "route53:ListHostedZones",
      "route53:ListHostedZonesByName",
      "route53:ListResourceRecordSets"
    ]

    resources = ["*"]
  }
}

resource "aws_iam_policy" "external_dns" {
  name        = "microbank-external-dns-policy"
  description = "Scoped Route53 permissions for ExternalDNS"

  policy = data.aws_iam_policy_document.external_dns.json

  tags = local.common_tags
}

# --------------------------------------------------
# AWS Load Balancer Controller IAM Policy
# --------------------------------------------------

data "aws_iam_policy_document" "alb_controller" {

  statement {
    sid    = "AllowElasticLoadBalancing"
    effect = "Allow"

    actions = [
      "elasticloadbalancing:*"
    ]

    resources = ["*"]
  }

  statement {
    sid    = "AllowEC2DiscoveryAndManagement"
    effect = "Allow"

    actions = [
      "ec2:Describe*",
      "ec2:AuthorizeSecurityGroupIngress",
      "ec2:RevokeSecurityGroupIngress",
      "ec2:CreateSecurityGroup",
      "ec2:DeleteSecurityGroup",
      "ec2:CreateTags",
      "ec2:DeleteTags"
    ]

    resources = ["*"]
  }

  statement {
    sid    = "AllowCertificateAndWAFDiscovery"
    effect = "Allow"

    actions = [
      "acm:DescribeCertificate",
      "acm:ListCertificates",
      "acm:GetCertificate",
      "waf-regional:GetWebACL",
      "waf-regional:GetWebACLForResource",
      "waf-regional:AssociateWebACL",
      "waf-regional:DisassociateWebACL",
      "wafv2:GetWebACL",
      "wafv2:GetWebACLForResource",
      "wafv2:AssociateWebACL",
      "wafv2:DisassociateWebACL",
      "shield:DescribeProtection",
      "shield:GetSubscriptionState"
    ]

    resources = ["*"]
  }

  statement {
    sid    = "AllowServiceLinkedRole"
    effect = "Allow"

    actions = [
      "iam:CreateServiceLinkedRole"
    ]

    resources = ["*"]

    condition {
      test     = "StringEquals"
      variable = "iam:AWSServiceName"

      values = [
        "elasticloadbalancing.amazonaws.com"
      ]
    }
  }
}

resource "aws_iam_policy" "alb_controller" {
  name        = "microbank-alb-controller-policy"
  description = "IAM permissions for AWS Load Balancer Controller"

  policy = data.aws_iam_policy_document.alb_controller.json

  tags = local.common_tags
}

# --------------------------------------------------
# ACM public certificate
# --------------------------------------------------

module "acm" {
  source = "../../modules/security/acm"

  domain_name = "*.microbankapp.com"

  hosted_zone_id = data.terraform_remote_state.dns.outputs.public_zone_id

  subject_alternative_names = [
    "microbankapp.com"
  ]

  tags = local.common_tags
}
