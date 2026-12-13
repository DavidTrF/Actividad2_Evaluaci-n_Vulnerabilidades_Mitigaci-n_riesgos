#!/bin/bash

cat << 'EOF' > Vagrantfile
Vagrant.configure("2") do |config|
  config.vm.define "ms3-ubuntu" do |ms3|
    ms3.vm.box = "rapid7/metaspoitable3-ub1404"
    ms3.vm.hostname = "metasploitable3-ub"
    ms3.vm.netwotk "private_network", ip: "192.168.56.101"

    ms3.vm.provider "virtualbox" do |vb|
       vb.name = "Metasploitable3-Ubuntu"
       vb.memory = "2048"
       vb.cpus = 2
    end

    ms3.vm-provider "libvirt" do |lv|
       lv.memory = "2048"
       lv.cpus = 2
    end
  end
end
EOF


cat  << 'EOF' > docker-compose.yaml
services:
  secops-attacker:
     image: kalilinux/kali-rolling
     container_name: secops-attacker
     network_mode: "host"
     tty: true
     stdin_open: true
     volumes:
       - ./evidencias:/evidencias
       - ./scripts:/scripts
     command: >
       bash -c "apt-get update && apt-get install -y --no-install-recommends
       nmap metasploit-framework nikto smbclient default-mysql-client
       curl netcat-traditional python3 python3-pip awscli && tail -f /dev/null"
  
  localstack:
     image: localstack/localstack:latest
     container_name: secops-localstack
     ports:
       - "127.0.0.1:4566:4566"
     environment:
       - SERVICES=s3,iam
       - DEFAULT_REGION=us-east-1
     volumes:
       - "./evidencias/cloud_sim:/tmp/cloud_sim"
EOF
