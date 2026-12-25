# Terraform – Types of Blocks
- Terraform configuration language (HCL) mein commonly 8 important block types use hote hain. Inke alawa kuch advanced blocks bhi hain.
# Main Terraform Blocks
No.	Block	         Purpose
1  - terraform	 - Terraform settings and provider requirements
2	 - provider	   - Cloud provider configure karna
3	 - resource	   - Infrastructure create/manage karna
4	 - data	       -  Existing infrastructure ki information read karna
5	 - variable	   - Input values define karna
6	 - output	     - Results display karna
7	 - locals	     - Local values define karna
8	 - module	     - Reusable Terraform code call karna

# Examples of all 8 blocks
1. Terraform block
terraform {
  required_version = ">= 1.5.0"
}


2. Provider block
provider "aws" {
  region = "ap-south-1"
}


3. Resource block
resource "aws_instance" "my_server" {
  ami           = var.ami_id
  instance_type = "t3.micro"
}


4. Data block
data "aws_vpc" "default" {
  default = true
}


5. Variable block
variable "instance_type" {
  type    = string
  default = "t3.micro"
}


6. Output block
output "instance_id" {
  value = aws_instance.my_server.id
}


7. Locals block
locals {
  project_name = "avi-devops"
  environment  = "dev"
}


8. Module block
module "ec2" {
  source        = "./modules/ec2"
  instance_type = var.instance_type
}


3. Advanced Terraform blocks and features
Name	Purpose
import	Existing resource ko Terraform state mein import karna
moved	State address change karna
removed	Resource ko state se remove karne ka declarative method
check	Infrastructure conditions validate karna
ephemeral	Temporary sensitive data handle karna
action	Supported Terraform actions define karna