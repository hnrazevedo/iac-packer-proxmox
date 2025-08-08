cdrom
text
skipx
ignoredisk --only-use=sda
keyboard --vckeymap=br-abnt2 --xlayouts='br'
lang en_US.UTF-8
network --bootproto=static --ip=192.168.100.251  --netmask=255.255.255.0 --gateway=192.168.100.1 --nameserver 192.168.100.1 --hostname=localhost
selinux --disabled
rootpw --iscrypted $6$iYCP5f.WI1Ycl4eS$t892t0KfyZ7VdyClNv1/EdwcUO4Vii1as8h3/QL6/bf9lzDJ0EVqR1L27Z11caDvRzNmKUj478uhd5ROVZYZ// 
services --disabled chronyd,bluetooth,firewalld,postfix,at,cups,gpm,openibd,tuned
timezone America/Sao_Paulo --utc
bootloader --append=" crashkernel=auto" --location=mbr --boot-drive=sda
clearpart --none --initlabel

part /boot --fstype=xfs --size=1024 --asprimary --ondisk=sda
part pv.01 --size=49152 --grow --asprimary --ondisk=sda
volgroup vgSys pv.01

logvol /                  --vgname=vgSys --fstype=xfs --name=root_lv      --size=18428
logvol swap               --vgname=vgSys --fstype=xfs --name=swap_lv      --size=1024
logvol /var               --vgname=vgSys --fstype=xfs --name=var_lv       --size=8192
logvol /var/log           --vgname=vgSys --fstype=xfs --name=varlog_lv    --size=6144
logvol /var/log/audit     --vgname=vgSys --fstype=xfs --name=audit_lv     --size=4096
logvol /tmp               --vgname=vgSys --fstype=xfs --name=tmp_lv       --size=4096
logvol /opt               --vgname=vgSys --fstype=xfs --name=opt_lv       --size=3072
logvol /home              --vgname=vgSys --fstype=xfs --name=home_lv      --size=4096
logvol /var/log/journal   --vgname=vgSys --fstype=xfs --name=journal_lv   --size=1024

reboot

%packages --ignoremissing --excludedocs
@Base
at
audit
curl
dhclient
dracut-config-generic
dracut-fips
dracut-fips-aesni
dracut-network
firewalld
gcc
glibc
initial-setup
initscripts
iotop
ipa-client
iproute
iprutils
iptables
iputils
irqbalance
kbd
kexec-tools
ksh
less
lsscsi
make
man-db
mtr
ncurses
openssh-clients
openssh-keycat
openssh-server
perl
plymouth
policycoreutils
procps-ng
rdma-core
python3-distro
rpm
rsyslog
selinux-policy-mls
selinux-policy-targeted
setup
sg3_utils
shadow-utils
subscription-manager
sudo
sysfsutils.x86_64
sysstat
systemd
tar
tboot
telnet
tuned
util-linux
vim
vim-minimal
wget
xfsprogs
yum
sos
jq
-iwl*
-btrfs-progs
-iscsi-initiator-utils*

%end

%post --log=/var/log/ks.post.log

sed -i 's/^#PermitRootLogin.*/PermitRootLogin yes/g' /etc/ssh/sshd_config 

%end