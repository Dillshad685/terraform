variable "environment" {
    default = "dev"
    type = string
}

variable "instances" {
    default = [ "mongodb", "mysql", "rabbitmq" ]
    type = string
}

