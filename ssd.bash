#!/bin/bash

# ////////////////| Disk / SSD |////////////////

alias lsblkf='lsblk -o NAME,SIZE,FSTYPE,MOUNTPOINTS,MODEL'

alias irq='cat /proc/interrupts'
alias cpuf='lscpu'
alias mem='free -h'

# System maintenance
alias apt-check='sudo dpkg --audit && sudo apt-get check'
alias apt-clean='sudo apt clean && sudo apt autoclean'
alias apt-unused='sudo apt autoremove --purge'
alias ssd-trim='sudo fstrim -av'

# Storage monitoring
alias disk='df -hT'
alias disk-root='sudo du -xhd1 / | sort -hr'
alias disk-home='du -xhd1 ~ | sort -hr'
alias disk-usr='sudo du -xhd1 /usr | sort -hr'
alias disk-var='sudo du -xhd1 /var | sort -hr'
alias disk-share='sudo du -xhd1 /usr/share | sort -hr'
alias disk-lib='sudo du -xhd1 /var/lib | sort -hr'
alias disk-log='sudo du -ahx /var/log | sort -hr | head -20'
alias disk-cache='du -hd1 ~/.cache | sort -hr'
alias disk-opt='sudo du -xhd1 /opt | sort -hr'

alias disk-large='sudo find / -xdev -type f -size +1G -exec du -h {} + 2>/dev/null | sort -hr'
alias disk-packages="dpkg-query -Wf='\${Installed-Size}\t\${Package}\n' | sort -nr | head -30 | numfmt --field=1 --from-unit=1024 --to=iec"

disk_dir() {
    du -hd1 "${1:-.}" 2>/dev/null | sort -hr
}

log_nvme() {
    if [[ "$1" != "0" && "$1" != "1" ]]; then
        echo "Usage: log_nvme {0|1}"
        return 1
    fi

    sudo nvme smart-log "/dev/nvme$1"
}

# ////////////////| End |////////////////
