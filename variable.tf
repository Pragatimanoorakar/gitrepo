variable "ec2_instance_type" {
    default = "t2.micro"
    type = string
}

variable "ec2_root_storage_size" {
    default = 15
    type = number
}

#variable "ec2_ami_id" {
 #   ami_id = ""
  #  type = string
#}

var "ec2_env" {
    env = "prod"
    type = string
}