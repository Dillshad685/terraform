variable "instances" {
    #default = [ "mongodb", "redis"]
    default = {
        mongodb = "t3.micro"
        redis = "t3.micro"
    }
}
