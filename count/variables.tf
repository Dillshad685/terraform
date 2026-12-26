variable "environment" {
    default = "dev"
    type = string
}

variable "instances" {
    default = [ "mongodb", "mysql", "rabbitmq" ]
    type = list
}

variable "zoneid" {
    default = "Z030204422NBZNN1EN0B2"
}

variable "domain_name" {
    default = "dillshad.shop"
}
