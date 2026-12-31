#!/usr/bin/env bash

# dv-base common functions

DV_ROOT="/opt/dv"
DV_BASE="/opt/dv/dvbase"
DV_STATE="/var/opt/dv"
DV_LOG="/var/log/dv"

log_info() {
    echo "[INFO] $*"
}

log_warn() {
    echo "[WARN] $*" >&2
}

log_error() {
    echo "[ERROR] $*" >&2
}

die() {
    log_error "$*"
    exit 1
}

require_root() {
    [[ "${EUID}" -eq 0 ]] || die "Root privileges required."
}

require_command() {
    command -v "$1" >/dev/null 2>&1 ||
        die "Required command not found: $1"
}

require_debian() {
    [[ -f /etc/os-release ]] || die "Cannot identify operating system."

    . /etc/os-release

    [[ "${ID}" == "debian" && "${VERSION_ID}" == "13" ]] ||
        die "Debian 13 is required."
}

# Update the APT package index once per installer execution.
# Pass "force" to explicitly refresh it again.
update_package_index() {
    local force="${1:-}"

    if [[ "${DV_PACKAGE_INDEX_UPDATED:-false}" == "true" &&
          "${force}" != "force" ]]; then
        log_info "Package index already updated"
        return 0
    fi

    log_info "Updating package index"
    apt-get update

    DV_PACKAGE_INDEX_UPDATED=true
}
