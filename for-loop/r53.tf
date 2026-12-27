resource "aws_route53_record" "roboshop" {
  for_each        = aws_instance.terraform
  zone_id         = var.zoneid
  name            = "${each.key}.${var.domain_name}" #mongodb.dillshad.shop
  type            = "A"
  ttl             = 300
  records         = [each.value.private_ip]
  allow_overwrite = true
}