
resource "aws_ses_domain_identity" "this" {
  domain = var.domain
}

# Domain ownership verification
resource "aws_route53_record" "verification" {
  zone_id = var.hosted_zone_id
  name    = "_amazonses.${var.domain}"
  type    = "TXT"
  ttl     = 600

  records = [
    aws_ses_domain_identity.this.verification_token
  ]
}

resource "aws_ses_domain_identity_verification" "this" {
  domain = aws_ses_domain_identity.this.domain

  depends_on = [
    aws_route53_record.verification
  ]
}

# Easy DKIM
resource "aws_ses_domain_dkim" "this" {
  domain = aws_ses_domain_identity.this.domain

  depends_on = [
    aws_ses_domain_identity_verification.this
  ]
}

resource "aws_route53_record" "dkim" {
  count = 3

  zone_id = var.hosted_zone_id
  name    = "${aws_ses_domain_dkim.this.dkim_tokens[count.index]}._domainkey.${var.domain}"
  type    = "CNAME"
  ttl     = 600

  records = [
    "${aws_ses_domain_dkim.this.dkim_tokens[count.index]}.dkim.amazonses.com"
  ]
}

# Custom MAIL FROM domain
resource "aws_ses_domain_mail_from" "this" {
  domain = aws_ses_domain_identity.this.domain

  mail_from_domain = "${var.mail_from_subdomain}.${var.domain}"

  behavior_on_mx_failure = "RejectMessage"

  depends_on = [
    aws_route53_record.mail_from_mx,
    aws_route53_record.mail_from_spf
  ]
}

# MAIL FROM MX record
resource "aws_route53_record" "mail_from_mx" {
  zone_id = var.hosted_zone_id
  name    = "${var.mail_from_subdomain}.${var.domain}"
  type    = "MX"
  ttl     = 600

  records = [
    "10 feedback-smtp.${var.aws_region}.amazonses.com"
  ]
}

# MAIL FROM SPF record
resource "aws_route53_record" "mail_from_spf" {
  zone_id = var.hosted_zone_id
  name    = "${var.mail_from_subdomain}.${var.domain}"
  type    = "TXT"
  ttl     = 600

  records = [
    "v=spf1 include:amazonses.com -all"
  ]
}

# IAM policy for the Notification Service
data "aws_iam_policy_document" "ses_send" {
  statement {
    sid    = "AllowSendingEmail"
    effect = "Allow"

    actions = [
      "ses:SendEmail",
      "ses:SendRawEmail"
    ]

    resources = [
      aws_ses_domain_identity.this.arn
    ]
  }
}

resource "aws_iam_policy" "notification_service" {
  name        = "${var.name}-notification-service-send-email"
  description = "Allow the Microbank Notification Service to send email using SES"

  policy = data.aws_iam_policy_document.ses_send.json

  tags = var.tags
}
