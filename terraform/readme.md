# Ansible Installation
- sudo apt-add-repository ppa:ansible/ansible
- sudo apt update
- sudo apt install ansible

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

# key file should be in controller node dir
eg.mkdir keys /cd keys/ <keyname> paste key private key in key file with 400 permission 

ansible <variable_name>
# Example:
ansible servers -m ping