resource "aws_instance" "terraform" {
    #count = 0
    count = length(var.instances)
    ami = "ami-0055977a6e828a4f4"
    instance_type = var.environment == "dev" ? "t3.micro" : "t3.small"
    vpc_security_group_ids = [aws_security_group.allow_all.id] 
    tags = {
        Name = var.instances[count.index]
        Terraform = "true"
    }
}

resource "aws_security_group" "allow_all"{
    name = "allow-all"

egress {
    from_port   = 0 #from port 0 to port 0 all ports
    to_port     = 0
    protocol    = "-1" #-1 means all protocols
    cidr_blocks = ["0.0.0.0/0"] #internet
}
ingress {
    from_port   = 0 #from port 0 to port 0 all ports
    to_port     = 0
    protocol    = "-1" #-1 means all protocols
    cidr_blocks = ["0.0.0.0/0"] #internet
}
tags = {
    Name = "allow-all"
}

}
