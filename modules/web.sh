mod_web_scan() {
  local target="$1"
  require_target "${target}" || return 1
  ensure_dirs
  local url="${target}"
  if [[ "${url}" != http://* && "${url}" != https://* ]]; then
    url="https://${target}"
  fi
  local base
  base="$(loot_path web "${target}")"

  if need_cmd whatweb; then
    whatweb -a 3 "${url}" | tee "${base}.whatweb"
  fi

  if need_cmd gobuster && [[ -f "${DIRB_COMMON}" ]]; then
    gobuster dir -u "${url}" -w "${DIRB_COMMON}" -q -o "${base}.gobuster" || true
  fi

  if need_cmd ffuf && [[ -f "${DIRB_COMMON}" ]]; then
    ffuf -u "${url}/FUZZ" -w "${DIRB_COMMON}" -mc 200,204,301,302,307,401,403 -of md -o "${base}.ffuf.md" || true
  fi

  if need_cmd nuclei; then
    nuclei -u "${url}" -silent -o "${base}.nuclei" || true
  fi

  ok "web → ${base}.*"
}

mod_wpscan() {
  local url="$1"
  require_target "${url}" || return 1
  require_cmd wpscan || return 1
  ensure_dirs
  if [[ "${url}" != http://* && "${url}" != https://* ]]; then
    url="https://${url}"
  fi
  local out
  out="$(loot_path wpscan "${url}").txt"
  wpscan --url "${url}" --no-update -o "${out}" || true
  ok "wpscan → ${out}"
}

mod_findsploit() {
  local q="${*:-}"
  if [[ -z "${q}" ]]; then
    err "Usage: corescript findsploit <suche>"
    return 1
  fi
  if need_cmd findsploit; then
    findsploit "${q}"
  elif need_cmd searchsploit; then
    searchsploit "${q}"
  else
    err "weder findsploit noch searchsploit gefunden"
    return 1
  fi
}

mod_web_menu() {
  echo
  echo "  1) whatweb + gobuster + nuclei"
  echo "  2) wpscan"
  echo "  3) findsploit / searchsploit"
  echo "  b) zurück"
  echo
  local c
  read -r -p "web> " c
  case "${c}" in
    1)
      local t
      read -r -p "URL/Host: " t
      mod_web_scan "${t}"
      ;;
    2)
      local t
      read -r -p "WordPress-URL: " t
      mod_wpscan "${t}"
      ;;
    3)
      local q
      read -r -p "Suche: " q
      mod_findsploit "${q}"
      ;;
    b|q|"") ;;
    *) warn "unbekannt: ${c}" ;;
  esac
}
