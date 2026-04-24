Vagrant.configure("2") do |config|
  config.vm.box = "ubuntu/jammy64"         # Ubuntu 22.04 LTS
  config.vm.hostname = "dz1-vm"

  # Порт-форвардинг: хост:8080 -> гость:80
  config.vm.network "forwarded_port", guest: 80, host: 8080

  # Ресурсы VM
  config.vm.provider "virtualbox" do |vb|
    vb.name   = "dz1-vm"
    vb.cpus   = 1
    vb.memory = 1024
  end

  # Provisioning через shell-скрипт
  config.vm.provision "shell", path: "provision.sh"
end