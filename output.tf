#output when you are using "for_each" meta arguments

output "ec2_public_ip" {
    value = [
      for key in aws_instance.my_instance : key.public_ip 
    ]
}

output "ec2_private_ip" {
    value = [
        for key in aws_instance.my_instance : key.private_ip
    ]
}


# output when you are using "count" meta argument, Add * if you are creating more than 1 instance 

output "ec2_public_ip" {
    value = aws_instance.my_instance[*].public_ip
}


output "ec2_private_ip" {
    value = aws_instance.my_instance[*].private_ip

}

output "ec2_dns" {
    value = aws_instance.my_instance.public_dns
}