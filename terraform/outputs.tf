
# # output "public_ip" {
# #   value = {
# #     for name, instances in aws_instance.my_instance : name => {
# #     public_ip = instances.public_ip
# #     user= var.instances[name].user
# #   }
# #   }

# output "public_ip" {
#   description = "Public IP and username of EC2 instances"

#   value = {
#     for name, instance in aws_instance.my_instance : name => {
#       public_ip = instance.public_ip
#       user      = var.instances[name].user
#     }
#   }
# }

# output "instance_id" {
#   description = "ID of each EC2 instance"

#   value = {
#     for name, instance in aws_instance.my_instance :
#     name => instance.id
#   }
# }

# output "instance_ip" {
#   description = "Private IP address of each EC2 instance"

#   value = {
#     for name, instance in aws_instance.my_instance :
#     name => instance.private_ip
#   }
# }

output "public_ip" {
  description = "Public IP, DNS and username of EC2 instances"

  value = {
    for name, instance in aws_instance.my_instance : name => {
      public_ip   = instance.public_ip
      public_dns  = instance.public_dns
      private_ip  = instance.private_ip
      private_dns = instance.private_dns
      user        = var.instances[name].user
    }
  }
}

output "instance_id" {
  description = "ID of each EC2 instance"

  value = {
    for name, instance in aws_instance.my_instance :
    name => instance.id
  }
}