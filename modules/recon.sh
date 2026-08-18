mod_recon_usage() {
  cat <<EOF
Usage:
  corescript recon <ziel> [quick|full|web|subs]
  corescript nmap  <ziel> [quick|full]
  corescript nuclei <ziel>
  corescript subs  <domain>

quick  nmap Top-Ports + whatweb wenn HTTP offen
full   nmap -p- + nuclei
web    whatweb + gobuster + nuclei http
subs   subfinder + ${HTTPX_BIN}
EOF
}

mod_nmap() {
  local target="$1"
  local mode="${2:-quick}"
  require_target "${target}" || return 1
  require_cmd nmap || return 1
  ensure_dirs
  local out
  out="$(loot_path nmap "${target}")"
  local args
  if [[ "${mode}" == "full" ]]; then
    # shellcheck disable=SC2206
    args=(${NMAP_FULL_ARGS})
  else
    # shellcheck disable=SC2206
    args=(${NMAP_QUICK_ARGS})
  fi
  info "nmap ${args[*]} -oA ${out} ${target}"
  nmap "${args[@]}" -oA "${out}" "${target}"
  ok "nmap → ${out}.*"
}

mod_nuclei() {
  local target="$1"
  require_target "${target}" || return 1
  require_cmd nuclei || return 1
  ensure_dirs
  local out
  out="$(loot_path nuclei "${target}").txt"
  info "nuclei -u ${target}"
  nuclei -u "${target}" -silent -o "${out}"
  ok "nuclei → ${out}"
}

mod_subs() {
  local domain="$1"
  require_target "${domain}" || return 1
  require_cmd subfinder || return 1
  ensure_dirs
  local base
  base="$(loot_path subs "${domain}")"
  subfinder -d "${domain}" -silent -o "${base}.subs"
  if need_cmd "${HTTPX_BIN}"; then
    "${HTTPX_BIN}" -silent -l "${base}.subs" -o "${base}.httpx"
  fi
  if need_cmd gau; then
    gau --subs "${domain}" > "${base}.gau" || true
  fi
  ok "subs → ${base}.*"
  [[ -f "${base}.subs" ]] && wc -l "${base}.subs"
}

mod_recon() {
  local target="${1:-}"
  local mode="${2:-quick}"
  if [[ -z "${target}" ]]; then
    mod_recon_usage
    return 1
  fi
  require_target "${target}" || return 1
  case "${mode}" in
    full)
      mod_nmap "${target}" full
      mod_nuclei "${target}"
      ;;
    web)
      mod_web_scan "${target}"
      ;;
    subs)
      mod_subs "${target}"
      ;;
    quick|*)
      mod_nmap "${target}" quick
      if need_cmd whatweb; then
        local out
        out="$(loot_path whatweb "${target}").txt"
        whatweb -a 3 "${target}" | tee "${out}"
      fi
      ;;
  esac
}

mod_sniper() {
  local target="${1:-}"
  local mode="${2:-normal}"
  require_target "${target}" || return 1
  if [[ ! -x "${SNIPER_BIN}" ]]; then
    err "sniper nicht gefunden (${SNIPER_BIN})"
    return 1
  fi
  info "sniper -t ${target} -m ${mode}"
  "${SNIPER_BIN}" -t "${target}" -m "${mode}"
}
