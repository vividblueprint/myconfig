#!/bin/bash

# ////////////////| Audio |////////////////

# Audio Info
alias audio-info='pactl info'
alias audio-status='wpctl status'
alias audio-cards='pactl list cards short'
alias audio-sinks='pactl list sinks short'
alias audio-sources='pactl list sources short'
alias audio-profiles="pactl list cards | grep -E 'Name:|a2dp|Active Profile'"
alias audio-all='pactl list'
alias audio-top='pw-top'
alias audio-monitor='pactl subscribe'
alias audio-gui='pavucontrol'

# Audio Service Management
alias audio-restart='systemctl --user restart pipewire pipewire-pulse wireplumber'
alias audio-services='systemctl --user status pipewire pipewire-pulse wireplumber'
alias audio-logs='journalctl --user -u pipewire -u pipewire-pulse -u wireplumber -f'

# Volume Control
alias vinfo='pactl get-sink-volume @DEFAULT_SINK@'
alias vup='pactl set-sink-volume @DEFAULT_SINK@ +5%'
alias vdown='pactl set-sink-volume @DEFAULT_SINK@ -5%'
alias vtoggle='pactl set-sink-mute @DEFAULT_SINK@ toggle'

vlab() {
    pactl list sinks short | cut -f1 | while read -r sink; do
        pactl set-sink-mute "$sink" 1
    done
    echo "🔇 Lab Mode: Muted"
}

vroom() {
    VOLUME=70
    pactl set-sink-volume @DEFAULT_SINK@ ${VOLUME}%
    pactl set-sink-mute @DEFAULT_SINK@ 0
    echo "🔊 Room Mode: ${VOLUME}%"
}

vdim() {
    VOLUME=30
    pactl set-sink-volume @DEFAULT_SINK@ ${VOLUME}%
    pactl set-sink-mute @DEFAULT_SINK@ 0
    echo "🔈 Dim Mode: ${VOLUME}%"
}

vfull() {
    pactl set-sink-volume @DEFAULT_SINK@ 100%
    pactl set-sink-mute @DEFAULT_SINK@ 0
    echo "🔊 Full Mode: 100%"
}

audio-vol() {
    if [[ ! "$1" =~ ^[0-9]+$ ]] || (( $1 > 100 )); then
        echo "Usage: audio-vol <0-100>"
        return 1
    fi

    pactl set-sink-volume @DEFAULT_SINK@ "${1}%"
}

audio-buffer() {
    if [[ ! "$1" =~ ^[0-9]+$ ]]; then
        echo "Usage: audio-buffer <size>"
        return 1
    fi

    pw-metadata -n settings 0 clock.force-quantum "$1"
}

audio-buffer-reset() {
    pw-metadata -n settings 0 clock.force-quantum 0
    pw-metadata -n settings 0 clock.force-rate 0
}

# ////////////////| End |////////////////
