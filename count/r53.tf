resource "aws_route53_record" "roboshop" {
  count = length(var.instances)
  zone_id = "$(var.zoneid)"
  name    = "${var.instances[count.index]}.${var.domain_name}" #mongodb.dillshad.shop
  type    = "A"
  ttl     = 300
  records = [aws_instance.terraform[count.index].private_ip]
  allow_overwrite = true
}
