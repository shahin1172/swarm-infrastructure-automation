
Vagrant.configure("2") do |config|

  # Shared operating system
  config.vm.box = "ubuntu/jammy64"

  # =========================
  # Manager Node
  # =========================

  config.vm.define "manager-1" do |manager|

    manager.vm.hostname = "manager-1"

    manager.vm.network "private_network",
      ip: "192.168.56.10"

    manager.vm.network "forwarded_port",
      guest: 22,
      host: 2222,
      host_ip: "127.0.0.1",
      id: "ssh"

    manager.vm.provider "virtualbox" do |vb|

      vb.name = "swarm-manager-1"
      vb.memory = 2048
      vb.cpus = 2

    end
  end

  # =========================
  # Worker Node
  # =========================

  config.vm.define "worker-1" do |worker|

    worker.vm.hostname = "worker-1"

    worker.vm.network "private_network",
      ip: "192.168.56.11"

    worker.vm.network "forwarded_port",
      guest: 22,
      host: 2200,
      host_ip: "127.0.0.1",
      id: "ssh"

    worker.vm.provider "virtualbox" do |vb|

      vb.name = "swarm-worker-1"
      vb.memory = 2048
      vb.cpus = 2

    end
  end

end
