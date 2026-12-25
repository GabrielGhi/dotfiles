#!/usr/bin/env bash
# Menu de sessão com fuzzel (Super + Alt + C)
lock="$HOME/.local/share/quickshell-lockscreen/lock.sh"
op=$(printf '%s\n' Bloquear Suspender Sair Reiniciar Desligar | fuzzel --dmenu --prompt 'Sessão: ') || exit 0

case "$op" in
    Bloquear)  exec "$lock" ;;
    Suspender) "$lock" & sleep 1; systemctl suspend ;;
    Sair)      uwsm stop ;;
    Reiniciar) systemctl reboot ;;
    Desligar)  systemctl poweroff ;;
esac
