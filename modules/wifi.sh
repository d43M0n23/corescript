# Kali-native WiFi-Audit. Ersetzt lscript 2.1.5, nicht die 2021er-Klone.

mod_wifi_status() {
  echo
  echo -e "${c_bold}Interfaces${c_reset}"
  ip -br link || true
  echo
  if need_cmd iw; then
    echo -e "${c_bold}Wireless${c_reset}"
    iw dev 2>/dev/null || true
  fi
}

mod_wifi_launch() {
  local tool="$1"
  case "${tool}" in
    airgeddon)
      if need_cmd airgeddon; then
        airgeddon
      elif [[ -x /usr/share/airgeddon/airgeddon.sh ]]; then
        bash /usr/share/airgeddon/airgeddon.sh
      else
        err "airgeddon nicht installiert (apt install airgeddon)"
        return 1
      fi
      ;;
    wifite)
      require_cmd wifite || return 1
      wifite
      ;;
    bettercap)
      require_cmd bettercap || return 1
      bettercap
      ;;
    *)
      err "unbekanntes wifi-tool: ${tool}"
      return 1
      ;;
  esac
}

mod_wifi_menu() {
  echo
  echo "  lscript 2.1.5 ist archiviert (2021, tot)."
  echo "  Hier nur noch Kali-Tools:"
  echo
  echo "  1) airgeddon"
  echo "  2) wifite"
  echo "  3) bettercap"
  echo "  4) Interfaces"
  echo "  b) zurück"
  echo
  local c
  read -r -p "wifi> " c
  case "${c}" in
    1) mod_wifi_launch airgeddon ;;
    2) mod_wifi_launch wifite ;;
    3) mod_wifi_launch bettercap ;;
    4) mod_wifi_status ;;
    b|q|"") ;;
    *) warn "unbekannt: ${c}" ;;
  esac
}
