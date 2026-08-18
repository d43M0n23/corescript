mod_status() {
  echo
  echo -e "${c_bold}Kali / Kernel${c_reset}"
  echo "  $(. /etc/os-release; echo "${PRETTY_NAME}")"
  echo "  $(uname -r)"
  echo
  echo -e "${c_bold}Recon${c_reset}"
  tool_line nmap
  tool_line nuclei
  tool_line subfinder
  tool_line "${HTTPX_BIN}" httpx
  tool_line gau
  tool_line amass
  tool_line naabu
  tool_line gobuster
  tool_line ffuf
  tool_line whatweb
  echo
  echo -e "${c_bold}Frameworks${c_reset}"
  tool_line sniper
  tool_line sherlock
  tool_line theHarvester
  tool_line recon-ng
  tool_line wpscan
  tool_line findsploit
  echo
  echo -e "${c_bold}WiFi${c_reset}"
  tool_line airgeddon
  tool_line wifite
  tool_line bettercap
  echo
  echo -e "${c_bold}Pfade${c_reset}"
  echo "  workspace   ${WORKSPACE_DIR}"
  echo "  loot        ${LOOT_DIR}"
  echo "  sniper      ${SNIPER_DIR}"
  echo "  sherlock    ${SHERLOCK_LISTS}"
  if [[ -x "${SNIPER_BIN}" ]]; then
    echo "  sniper ver  $(grep -E '^VER=' "${SNIPER_DIR}/sniper" 2>/dev/null | head -1)"
  fi
}

mod_update() {
  if [[ "${EUID}" -ne 0 ]]; then
    err "apt-Update braucht root"
    return 1
  fi
  export DEBIAN_FRONTEND=noninteractive
  info "apt-get update"
  apt-get update -y
  info "apt-get full-upgrade"
  apt-get full-upgrade -y -o Dpkg::Options::="--force-confdef" -o Dpkg::Options::="--force-confold"
  apt-get autoremove -y --purge
  apt-get autoclean -y
  if need_cmd nuclei; then
    info "nuclei templates"
    nuclei -update-templates || true
  fi
  ok "System-Update fertig"
}

mod_loot() {
  ensure_dirs
  info "Loot: ${LOOT_DIR}"
  ls -la "${LOOT_DIR}" || true
  if need_cmd xdg-open && [[ -n "${DISPLAY:-}" ]]; then
    xdg-open "${LOOT_DIR}" >/dev/null 2>&1 || true
  fi
}
