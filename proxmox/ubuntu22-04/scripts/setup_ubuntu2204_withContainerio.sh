#!/usr/bin/bash

# Prepares a Ubuntu Server guest operating system.

# ## This isn't required on 10.3.10+ of tools
# ### Disable and clean tmp. ### 
# echo '> Disabling and clean tmp ...'
# sed -i 's/D/#&/' /usr/lib/tmpfiles.d/tmp.conf

# #### Update the guest operating system. ###
echo '> Updating the guest operating system ...'
sudo apt-get update
sudo apt-get -y upgrade

cat << 'EOL' | sudo tee /etc/rc.local
#!/bin/sh -ef
#
# rc.local
#
# This script is executed at the end of each multiuser runlevel.
# Make sure that the script will "" on success or any other
# value on error.
#
# In order to enable or disable this script just change the execution
# bits.
#
# By default this script does nothing.
# dynamically create hostname (optional)
if hostname | grep localhost; then
    hostnamectl set-hostname "$(head /dev/urandom | tr -dc A-Za-z0-9 | head -c 13 ; echo '')"
fi
test -f /etc/ssh/ssh_host_dsa_key || dpkg-reconfigure openssh-server
exit 0
EOL

# make sure the script is executable
chmod +x /etc/rc.local

### Create a cleanup script. ###
echo '> Creating cleanup script ...'
sudo cat <<EOF > /tmp/cleanup.sh
#!/bin/bash
# Cleans all audit logs.
echo '> Cleaning all audit logs ...'
if [ -f /var/log/audit/audit.log ]; then
cat /dev/null > /var/log/audit/audit.log
fi
if [ -f /var/log/wtmp ]; then
cat /dev/null > /var/log/wtmp
fi
if [ -f /var/log/lastlog ]; then
cat /dev/null > /var/log/lastlog
fi
# Cleans persistent udev rules.
echo '> Cleaning persistent udev rules ...'
if [ -f /etc/udev/rules.d/70-persistent-net.rules ]; then
rm /etc/udev/rules.d/70-persistent-net.rules
fi
# Cleans /tmp directories.
echo '> Cleaning /tmp directories ...'
rm -rf /tmp/*
rm -rf /var/tmp/*
# Cleans SSH keys.
echo '> Cleaning SSH keys ...'
rm -f /etc/ssh/ssh_host_*
# Sets hostname to localhost.
echo '> Setting hostname to localhost ...'
cat /dev/null > /etc/hostname
hostnamectl set-hostname localhost
# Cleans apt-get.
echo '> Cleaning apt-get ...'
apt-get clean
apt-get autoremove
# Cleans the machine-id.
echo '> Cleaning the machine-id ...'
truncate -s 0 /etc/machine-id
rm /var/lib/dbus/machine-id
ln -s /etc/machine-id /var/lib/dbus/machine-id
# Cleans shell history.
echo '> Cleaning shell history ...'
unset HISTFILE
history -cw
echo > ~/.bash_history
rm -fr /root/.bash_history
# Cloud Init Nuclear Option
rm -rf /etc/cloud/cloud.cfg.d/subiquity-disable-cloudinit-networking.cfg
rm -rf /etc/cloud/cloud.cfg.d/99-installer.cfg
echo "disable_vmware_customization: false" >> /etc/cloud/cloud.cfg
echo "# to update this file, run dpkg-reconfigure cloud-init
datasource_list: [ VMware, OVF, None ]" > /etc/cloud/cloud.cfg.d/90_dpkg.cfg
# Set boot options to not override what we are sending in cloud-init
echo `> modifying grub`
sed -i -e "s/GRUB_CMDLINE_LINUX_DEFAULT=\"\(.*\)\"/GRUB_CMDLINE_LINUX_DEFAULT=\"\"/" /etc/default/grub
update-grub
EOF

### Change script permissions for execution. ### 
echo '> Changeing script permissions for execution ...'
sudo chmod +x /tmp/cleanup.sh

### Install Containerd.io
echo '> Installing Containerd.io ...'
sudo apt-get install -y ca-certificates curl gnupg lsb-release
wget -O- https://download.docker.com/linux/ubuntu/gpg |\
    gpg --dearmor |\
    sudo tee /usr/share/keyrings/download-docker-ubuntu.gpg > /dev/null
echo "deb [signed-by=/usr/share/keyrings/download-docker-ubuntu.gpg] https://download.docker.com/linux/ubuntu jammy stable " |\
    sudo tee /etc/apt/sources.list.d/download-docker-ubuntu.list
sudo add-apt-repository "deb [arch=amd64] https://download.docker.com/linux/ubuntu jammy stable"
sudo apt-get update -y
sudo apt-get install containerd -y
# groupadd docker
# usermod -aG docker ubuntu

### Installation of runC (https://github.com/opencontainers/runc)
echo ' > Installing runC ...'
sudo wget -cqO- https://github.com/opencontainers/runc/releases/download/v1.1.4/runc.amd64 -O runc.amd64 &&\
    sudo install -m 755 runc.amd64 /usr/local/sbin/runc &&\
    rm runc.amd64 > /dev/null

### Installation of CNI Plugins (https://github.com/containernetworking/plugins)
echo ' > Installing CNI Plugins ...'
sudo mkdir -p /opt/cni/bin/
wget https://github.com/containernetworking/plugins/releases/download/v1.1.1/cni-plugins-linux-amd64-v1.1.1.tgz &&\
    sudo tar Cxzvf /opt/cni/bin cni-plugins-linux-amd64-v1.1.1.tgz &&\
    rm cni-plugins-linux-amd64-v1.1.1.tgz > /dev/null
sudo systemctl restart containerd

### Installation of nerdctl (https://github.com/containerd/nerdctl)
echo ' > Installing nerdctl ...'
wget https://github.com/containerd/nerdctl/releases/download/v0.23.0/nerdctl-0.23.0-linux-amd64.tar.gz &&\
    sudo tar Cxzvf /usr/local/bin nerdctl-0.23.0-linux-amd64.tar.gz &&\
    rm nerdctl-0.23.0-linux-amd64.tar.gz > /dev/null

### Executes the cleauup script. ###
echo '> Executing the cleanup script ...'
sudo /tmp/cleanup.sh

### All done. ###
echo '> Done.'

# EndOfOutput
echo '> Packer Template Build -- Complete'