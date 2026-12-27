variable "instances" {
    #default = [ "mongodb", "redis"]
    default = {
        mongodb = "t3.micro"
        redis = "t3.micro"
    }
}

variable "zoneid" {
    default = "[Z030204422NBZNN1EN0B2]"
}

variable "domain_name" {
    default = "dillshad.shop"
}
