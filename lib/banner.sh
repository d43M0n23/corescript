draw_banner() {
  echo -e "${c_red}+-------------------------------------------------+${c_reset}"
  echo -e "${c_red}  ________                             _____   __  ${c_reset}"
  echo -e "${c_red}  ___  __ \\_____ ____________ ____________  | / /  ${c_reset}"
  echo -e "${c_red}  __  / / /  __ \`/  _ \\_  __ \`__ \\  __ \\_   |/ /   ${c_reset}"
  echo -e "${c_red}  _  /_/ // /_/ //  __/  / / / / / /_/ /  /|  /    ${c_reset}"
  echo -e "${c_red}   _____/ \\__,_/ \\___//_/ /_/ /_/\\____//_/ |_/     ${c_reset}"
  echo -e "${c_red}+-------------------------------------------------+${c_reset}"
  echo -e "|  ${CORE_NAME} ${CORE_VERSION}  ·  ${CORE_DATE}                  |"
  echo -e "|  ${CORE_AUTHOR}  <${CORE_MAIL}>           |"
  echo -e "+-------------------------------------------------+"
}

draw_menu() {
  echo
  echo "  1) Status          installierte Tools"
  echo "  2) Recon           nmap / subfinder / nuclei / gau"
  echo "  3) Sn1per          Community Edition ${c_turk}v9.2${c_reset}"
  echo "  4) Web             whatweb / gobuster / ffuf / wpscan"
  echo "  5) OSINT           sherlock / theHarvester / recon-ng"
  echo "  6) WiFi            airgeddon / wifite / bettercap"
  echo "  7) System          apt-Update, Nuclei-Templates"
  echo "  8) Loot            Workspace öffnen"
  echo "  q) Quit"
  echo
}
