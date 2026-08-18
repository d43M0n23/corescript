mod_sherlock() {
  local user="${1:-}"
  require_cmd sherlock || return 1
  if [[ -z "${user}" ]]; then
    err "Usage: corescript sherlock <username>"
    if [[ -f "${SHERLOCK_LISTS}/usernames.txt" ]]; then
      info "bekannte Listen: ${SHERLOCK_LISTS}/usernames.txt"
      cat "${SHERLOCK_LISTS}/usernames.txt"
    fi
    return 1
  fi
  ensure_dirs
  mkdir -p "${SHERLOCK_LISTS}"
  local out="${SHERLOCK_LISTS}/${user}.txt"
  info "sherlock ${user} → ${out}"
  sherlock "${user}" --timeout 10 --output "${out}" || true
  ok "sherlock → ${out}"
}

mod_harvester() {
  local domain="$1"
  require_target "${domain}" || return 1
  require_cmd theHarvester || return 1
  ensure_dirs
  local out
  out="$(loot_path harvester "${domain}").txt"
  theHarvester -d "${domain}" -b all -f "${out}" || theHarvester -d "${domain}" -b duckduckgo,bing,crtsh -f "${out}"
  ok "theHarvester → ${out}"
}

mod_osint_menu() {
  echo
  echo "  1) sherlock   Username über soziale Netze"
  echo "  2) theHarvester"
  echo "  3) recon-ng"
  echo "  4) Listen zeigen (${SHERLOCK_LISTS})"
  echo "  b) zurück"
  echo
  local c
  read -r -p "osint> " c
  case "${c}" in
    1)
      local u
      read -r -p "Username: " u
      mod_sherlock "${u}"
      ;;
    2)
      local d
      read -r -p "Domain: " d
      mod_harvester "${d}"
      ;;
    3)
      require_cmd recon-ng && recon-ng
      ;;
    4)
      ls -la "${SHERLOCK_LISTS}" 2>/dev/null || warn "keine Listen"
      [[ -f "${SHERLOCK_LISTS}/usernames.txt" ]] && cat "${SHERLOCK_LISTS}/usernames.txt"
      ;;
    b|q|"") ;;
    *) warn "unbekannt: ${c}" ;;
  esac
}
