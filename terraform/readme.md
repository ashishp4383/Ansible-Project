# Objective: Terraform se 3 EC2 instances create karna aur Ansible controller se Ubuntu, Red Hat aur Amazon Linux manage karna.
1. Terraform – Create EC2 Instances
Step 1: Initialize and deploy
- terraform init
- terraform fmt
- terraform validate
- terraform plan
- terraform apply

# Ansible Installation on Controller Node
- sudo apt-add-repository ppa:ansible/ansible -y
- sudo apt update
- sudo apt install ansible
- sudo apt update
- sudo apt install ansible -y
- ansible --version

3. Configure SSH Private Key
- Step 4: Set key permissions
- cd /home/ubuntu/keys
- chmod 400 <key_name>
- ls -l

# Check Status Of Ansible
- ansible --version


# Ubuntu EC2 instance se Ansible uninstall karne ke liye ye commands run karo.

# Uninstall Ansible
- sudo apt remove ansible ansible-core -y


# Remove unused dependencies
- sudo apt autoremove --purge -y


# Remove Ansible configuration and user data (optional)
- sudo rm -rf /etc/ansible
- rm -rf ~/.ansible
- rm -f ~/.ansible.cfg


# Verify uninstall
- ansible --version

# hosts file Configuration
[servers]
Iska matlab hai aapne ek group create kiya hai jiska naam servers hai.

worker-ubuntu ansible_host=<public_ipv4> ansible_user=<user_name>
worker-redhat ansible_host=<public_ipv4> ansible_user=<user_name>
worker-amazon ansible_host= <public_ipv4> ansible_user=<user_name>

[servers:vars]

ansible_ssh_private_key_file=/home/ubuntu/keys/<key_name>
ansible_python_interpreter=/usr/bin/python3
ansible_host_key_checking = False

# Ansible inventory running server names
ansible servers --list-hosts

# key file should be in controller node dir
eg.mkdir keys /cd keys/ <keyname> paste key private key in key file with 400 permission 

ansible <variable_name>
# Example:
ansible servers -m ping

# Ansible: From Inventory Configuration to Nginx Installation on Target Servers.
ansible <server-name> -a "sudo apt-get install nginx -y" -v

