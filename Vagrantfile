Vagrant.configure("2") do |config|

  # タイムアウトの増加
  config.vm.boot_timeout = 900

  config.vm.provider "virtualbox" do |vb|
    vb.memory = "2048"
#    vb.memory = "1024"
#    vb.cpus = 1
    vb.cpus = 2
    vb.gui = true
    vb.customize [
      "modifyvm", :id,
      "--ioapic", "on",
      "--graphicscontroller", "vmsvga",
      "--nicpromisc2", "allow-all"
    ]
  end

# https://github.com/dotless-de/vagrant-vbguest/issues/423
#  config.vbguest.installer_options = { allow_kernel_upgrade: true, auto_reboot: true }
#  config.vbguest.installer_hooks[:before_install] = ["dnf -y install bzip2 elfutils-libelf-devel gcc kernel kernel-devel kernel-headers make perl tar", "sleep 2"]

# AlmaLinux 10 / snmp_manager
#
  config.vm.define :snmp_manager do |snmp_manager|
    # 仮想ハードディスク
    snmp_manager.vm.disk :disk, size: "50GB", primary: true

    # 仮想マシンのOS
    # https://portal.cloud.hashicorp.com/vagrant/discover/almalinux/10-x86_64_v2
    snmp_manager.vm.box = "almalinux/10-x86_64_v2"
    snmp_manager.vm.box_version = "10.0.20250529"
    
    # https://stackoverflow.com/questions/43492322/vagrant-was-unable-to-mount-virtualbox-shared-folders
#    snmp_manager.vbguest.installer_options = { allow_kernel_upgrade: true }

    # NIC
#    snmp_manager.vm.network "private_network", mac: "00006c000103", ip: "192.168.111.103", virtualbox__intnet: true
    # ホストオンリーアダプター
    snmp_manager.vm.network "private_network", ip: "192.168.56.101"
    # 内部ネットワーク
    snmp_manager.vm.network "private_network", ip: "192.168.111.101", virtualbox__intnet: true

    # ホスト名
    snmp_manager.vm.hostname = "snmp-manager.example.jp"
    # 仮想マシンの表示名（VirtualBox Manager上）
    snmp_manager.vm.provider "virtualbox" do |vb|
      vb.name = "snmp-manager"
    end
    
    snmp_manager.vm.provision "shell", inline: $common_provisioning

#    # SELinuxを無効化
#    snmp_manager.vm.provision "shell", privileged: true, inline: <<-SHELL
#      sudo setenforce 0
##      sudo sed -i 's/^SELINUX=enforcing/SELINUX=disabled/' /etc/selinux/config
#    SHELL
#
#    # VBox Guest Additionsのインストールを強制
#    snmp_manager.vm.provision "shell", privileged: true, inline: <<-SHELL
#      sudo dnf -y update
#      # カーネルバージョンに合わせた開発ツールのインストール
#      # sudo dnf install -y kernel-devel-$(uname -r) gcc make perl bzip2 elfutils-libelf-devel
#      sudo dnf install -y gcc kernel-devel kernel-headers dkms make bzip2 perl
#      sudo sleep 2
#    SHELL

    # ゲストOSへシェルスクリプトファイルをコピー
    # snmpのパッケージ（SNMP Manager用）のインストールなど
    config.vm.provision "file", source: "vms/snmp_manager/scripts/setup_snmp_client.sh", destination: "/tmp/snmp_manager/scripts/setup_snmp_client.sh"
    
    snmp_manager.vm.provision "shell", privileged: true, inline: <<-SHELL
      chmod +x /tmp/snmp_manager/scripts/setup_snmp_client.sh
      /tmp/snmp_manager/scripts/setup_snmp_client.sh
    SHELL
  end

# AlmaLinux 10 / snmp_agent
#
  config.vm.define :snmp_agent do |snmp_agent|
    # 仮想ハードディスク
    snmp_agent.vm.disk :disk, size: "50GB", primary: true

    # 仮想マシンのOS
    # https://portal.cloud.hashicorp.com/vagrant/discover/almalinux/10-x86_64_v2
    snmp_agent.vm.box = "almalinux/10-x86_64_v2"
    snmp_agent.vm.box_version = "10.0.20250529"
    
    # https://stackoverflow.com/questions/43492322/vagrant-was-unable-to-mount-virtualbox-shared-folders
#    snmp_agent.vbguest.installer_options = { allow_kernel_upgrade: true }

    # NIC
#    snmp_agent.vm.network "private_network", mac: "00006c000103", ip: "192.168.111.103", virtualbox__intnet: true
    # ホストオンリーアダプター
    snmp_agent.vm.network "private_network", ip: "192.168.56.111"
    # 内部ネットワーク
    snmp_agent.vm.network "private_network", ip: "192.168.111.111", virtualbox__intnet: true

    # ホスト名
    snmp_agent.vm.hostname = "snmp-agent.example.jp"
    # 仮想マシンの表示名（VirtualBox Manager上）
    snmp_agent.vm.provider "virtualbox" do |vb|
      vb.name = "snmp-agent"
    end
    
    snmp_agent.vm.provision "shell", inline: $common_provisioning

#    # SELinuxを無効化
#    snmp_agent.vm.provision "shell", privileged: true, inline: <<-SHELL
#      sudo setenforce 0
##      sudo sed -i 's/^SELINUX=enforcing/SELINUX=disabled/' /etc/selinux/config
#    SHELL
#
#    # VBox Guest Additionsのインストールを強制
#    snmp_agent.vm.provision "shell", privileged: true, inline: <<-SHELL
#      sudo dnf -y update
#      # カーネルバージョンに合わせた開発ツールのインストール
#      # sudo dnf install -y kernel-devel-$(uname -r) gcc make perl bzip2 elfutils-libelf-devel
#      sudo dnf install -y gcc kernel-devel kernel-headers dkms make bzip2 perl
#      sudo sleep 2
#    SHELL

    # ゲストOSへシェルスクリプトファイルをコピー
    # snmpのパッケージ（SNMP Agent用）のインストールなど
    config.vm.provision "file", source: "vms/snmp_agent/scripts/setup_snmp_server.sh", destination: "/tmp/snmp_agent/scripts/setup_snmp_server.sh"
    
    # SNMP Agent用の設定ファイルのコピー
    config.vm.provision "file", source: "vms/snmp_agent/config/snmpd.conf", destination: "/tmp/snmp_agent/config/snmpd.conf"
    
    snmp_agent.vm.provision "shell", privileged: true, inline: <<-SHELL
      chmod +x /tmp/snmp_agent/scripts/setup_snmp_server.sh
      /tmp/snmp_agent/scripts/setup_snmp_server.sh
    SHELL
  end
  
end


#
# Common provisioning for all virtual machines
#
$common_provisioning = <<-'SCRIPT'
timedatectl set-timezone Asia/Tokyo
sed -e s/^'PasswordAuthentication no'/'PasswordAuthentication yes'/ /etc/ssh/sshd_config > /tmp/sshd_config
mv -f /tmp/sshd_config /etc/ssh/
chmod 0600 /etc/ssh/sshd_config
systemctl restart sshd.service
SCRIPT
