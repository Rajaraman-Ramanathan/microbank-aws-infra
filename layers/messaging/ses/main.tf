
module "ses" {
  source = "../../../modules/messaging/ses"

  name           = "microbank-ses"
  domain         = "microbankapp.com"
  hosted_zone_id = data.aws_route53_zone.public.zone_id

  mail_from_subdomain = "mail"
  aws_region          = "ap-south-1"

  tags = local.common_tags
}
