Vagrant.configure("2") do |config|
  config.vm.define "ms3-ubuntu" do |ms3|
    ms3.vm.box = "rapid7/metasploitable3-ub1404"
    ms3.vm.box_check_update = false
    ms3.ssh.username = "vagrant"
    ms3.ssh.password = "vagrant"
    ms3.ssh.insert_key = false
    ms3.vm.synced_folder ".", "/vagrant", disabled: true
    ms3.vm.hostname = "metasploitable3-ub"
    ms3.vm.network "private_network", ip: "192.168.56.101"

    ms3.vm.provider "virtualbox" do |vb|
       vb.name = "Metasploitable3-Ubuntu"
       vb.memory = "2048"
       vb.cpus = 2
    end

    ms3.vm.provider "libvirt" do |lv|
       lv.memory = "2048"
       lv.cpus = 2
    end
  end
end
