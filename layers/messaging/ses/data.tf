
data "aws_route53_zone" "public" {
  name         = "microbankapp.com."
  private_zone = false
}
