# This is a Simple Variable of type Map 

variable "instances" {
    description = "Map of instances name to AMI IDs,SSH Users and OS Family "
    
    type = map(object({
        ami = string
        user = string
        os_family = string
        instance_type = string

    }))

    # by default value to be put in the variable 
    default = {
        "control-node-ubuntu" = {
            ami = "ami-0e3c0368ae603fc18" # Ubuntu Server 26.04 LTS
            user = "ubuntu"
            os_family = "ubuntu"
            instance_type = "t3.micro"
        }
       "worker-ubuntu" = {
            ami = "ami-0e3c0368ae603fc18" # Ubuntu Server 26.04 LTS
            user = "ubuntu"
            os_family = "ubuntu"
            instance_type = "t3.micro"
        }
        "worker-redhat" = {
            ami = "ami-0004c7e48ea91999c" # Red Hat Enterprise Linux version 10 (HVM)
            user = "ec2-user"
            os_family = "redhat"
            instance_type = "t3.micro"
        }
        "worker-amazon" = {
            ami = "ami-06c475aada2079394" # Amazon Linux 2023 (kernel-6.18)
            user = "ec2-user"
            os_family = "amazon"
            instance_type = "t3.micro"
            
        }
    }
}