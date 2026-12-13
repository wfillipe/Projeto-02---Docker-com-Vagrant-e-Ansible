# Projeto 02 - Docker com Vagrant e Ansible
# Wilson Fillipe - Matricula: 20253180021

Vagrant.configure("2") do |config|
  config.vm.box = "debian/bookworm64"
  config.vm.hostname = "wilson.fillipe"
  config.vm.network "private_network", ip: "192.168.56.121"
  config.ssh.insert_key = false

  # O Ansible copia o Compose via SSH, sem precisar da pasta compartilhada.
  config.vm.synced_folder ".", "/vagrant", disabled: true

  config.vm.provider "virtualbox" do |vb|
    vb.memory = 1024
    vb.check_guest_additions = false
  end

  config.vm.provision "ansible" do |ansible|
    ansible.playbook = "playbook_ansible.yml"
  end
end
