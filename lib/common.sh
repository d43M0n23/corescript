# shared helpers for corescript 2.0

if [[ -z "${CORE_ROOT:-}" ]]; then
  echo "CORE_ROOT unset" >&2
  return 1
fi

# shellcheck source=/dev/null
source "${CORE_ROOT}/config/corescript.conf"

if [[ -f "${CORE_ROOT}/config/api_keys.local" ]]; then
  # shellcheck source=/dev/null
  source "${CORE_ROOT}/config/api_keys.local"
fi

c_reset='\033[0m'
c_bold='\033[1m'
c_red='\033[31m'
c_green='\033[32m'
c_yell='\033[33m'
c_blue='\033[34m'
c_mag='\033[35m'
c_turk='\033[36m'

ok()   { echo -e "${c_green}[+]${c_reset} $*"; }
info() { echo -e "${c_blue}[*]${c_reset} $*"; }
warn() { echo -e "${c_yell}[!]${c_reset} $*"; }
err()  { echo -e "${c_red}[-]${c_reset} $*" >&2; }

need_cmd() {
  command -v "$1" >/dev/null 2>&1
}

require_cmd() {
  if ! need_cmd "$1"; then
    err "fehlt: $1"
    return 1
  fi
}

ensure_dirs() {
  mkdir -p "${LOOT_DIR}" "${WORKSPACE_DIR}" "${SHERLOCK_LISTS}"
}

loot_path() {
  local kind="$1"
  local target="$2"
  local stamp
  stamp="$(date +%Y%m%d-%H%M%S)"
  local safe
  safe="$(printf '%s' "${target}" | tr '/:@' '___')"
  mkdir -p "${LOOT_DIR}/${kind}"
  echo "${LOOT_DIR}/${kind}/${safe}-${stamp}"
}

assert_not_forbidden_path() {
  local path="$1"
  local real
  real="$(readlink -f "${path}" 2>/dev/null || printf '%s' "${path}")"
  local tree
  for tree in "${FORBIDDEN_TREES[@]}"; do
    if [[ "${real}" == "$(readlink -f "${tree}" 2>/dev/null || echo "${tree}")"* ]]; then
      err "blockiert: ${path} liegt unter einem gesperrten Baum"
      return 1
    fi
  done
}

require_target() {
  local t="${1:-}"
  if [[ -z "${t}" ]]; then
    err "Ziel fehlt. Beispiel: corescript recon example.com"
    return 1
  fi
  if [[ "${t}" == *"04-h4cK3D"* ]] || [[ "${t}" == *"03-botnet"* ]]; then
    err "dieses Ziel ist gesperrt"
    return 1
  fi
}

pause() {
  echo
  read -r -p "Return zum Menü … " _
}

tool_line() {
  local bin="$1"
  local label="${2:-$1}"
  if need_cmd "${bin}"; then
    printf '  %-16s %s\n' "${label}" "$(command -v "${bin}")"
  else
    printf '  %-16s %s\n' "${label}" "MISSING"
  fi
}

run_tool() {
  local bin="$1"
  shift
  if ! require_cmd "${bin}"; then
    return 1
  fi
  info "${bin} $*"
  "${bin}" "$@"
}
