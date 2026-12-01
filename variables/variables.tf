variable "ami_id" {
    type = string
    default= "ami-0055977a6e828a4f4"
}

variable "instance_type" {
    type = string
    #default = "t3.micro"
}

variable "ec2_tags" {
    type = map
    default = {
    Name = "terraform"
    Terraform = "true"
    Course = "joindevops"
    }
}

variable egress_from_port {
    type = number
    default = 0
}

variable egress_to_port {
    type = number
    default = 0
}

variable ingress_from_port {
    type = number
    default = 0
}

variable ingress_to_port {
    type = number
    default = 0
}

variable sg_name {
    type = string
    default = "allow-all"
    description = "security group name to attach to ec2 instance"
}

variable protocol {
    type = string
    default = "-1"
}

variable cidr_range {
    type = list
    default = ["0.0.0.0/0"]
}