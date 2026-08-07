# key pair (login)

resource aws_key_pair my_key {
    key_name = "terra-ec2-pub-key"
    public_key = file("terra-key-ec2.pub")
}

# VPC & SEcurity 

resource aws_default_vpc default_vpc {
    VPC_name = "aws_vpc"

}

#Security group

resource aws_security_group sg {

    name = "aws-sg"
    description = "this issg for ec2 instance"
    vpc_id = aws_default_vpc.default_vpc.id
    
    #inbound  rules
    ingress {
        from_port = 22
        to_port = 22
        protocol = "tcp"
        cidr_block = ["0.0.0.0/0"]
        description = "shh open" 
    }
    ingress {
        from_port =80
        to_port = 80
        protocol = "tcp"
        cidr_block = ["0.0.0.0/0"]
    }

    ingress {
        from_port = 8000
        to_port = 8000
        protocol = "tcp "
        cidr_block = ["0.0.0.0/0"]
    }
    
    #outbound rules
    egress {
        from_port = 0
        to_port = 0
        protocol = "-1"
        description = "all access open outbound"

    }
}

resource "aws_instance" "my_instance" {
    
    for_each = tomap ({
        aws_instance_micro = "t2.micro"
        aws_instance_nano = "t2.nano"
    })     #for_each meta arguments

    #count = 2  #count is meta argumnet

    depends_on = [aws_security_group.sg ]  #meta arguments

    key_name = aws_key_pair.my_key.key_name
    security_groups = [aws_security_group.sg.name]
    instance_type = each.value
    #ami = var.ec2_ami_id
    user_data = file ("install_nginx.sh")

    root_block_device{
         volume_size = var.ec2_env == "prod" ? 20 : var.ec2_root_storage_size
         volume_type = "gp3"
    }
    tags {
        Name = each.key
    }
}