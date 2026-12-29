#!/usr/bin/env bash

set -euo pipefail

SOURCE_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

# Load dv-base common functions
source "${SOURCE_DIR}/lib/common.sh"

install_directories() {
    log_info "Creating DV directory structure"

    install -d -o root -g root -m 0755 \
        "${DV_BASE}/bin" \
        "${DV_BASE}/sbin" \
        "${DV_BASE}/lib" \
        "${DV_BASE}/etc" \
        "${DV_STATE}" \
        "${DV_LOG}" \
        "${DV_ROOT}/lib"
}

install_files() {
    log_info "Installing dv-base files"

    for directory in bin sbin lib; do
	if [[ -d "${SOURCE_DIR}/${directory}" ]]; then
            cp -a "${SOURCE_DIR}/${directory}/." \
               "${DV_BASE}/${directory}/"
	fi
    done

    install -o root -g root -m 0644 \
        "${SOURCE_DIR}/lib/common.sh" \
        "${DV_ROOT}/lib/common.sh"
    
    find "${SOURCE_DIR}/etc" -maxdepth 1 -type f \
        -name '*.sample' \
        -exec install -o root -g root -m 0640 \
        {} "${DV_BASE}/etc/" \;

    chown -R root:root "${DV_BASE}"
    chmod -R go-w "${DV_BASE}"
}

initialise_config() {
    local sample="${DV_BASE}/etc/dv-base.conf.sample"
    local config="${DV_BASE}/etc/dv-base.conf"

    if [[ ! -f "${config}" ]]; then
        log_info "Initialising dv-base configuration"
        install -o root -g root -m 0640 "${sample}" "${config}"
    else
        log_info "Existing dv-base configuration preserved"
    fi
}

main() {
    require_root
    require_debian

    log_info "Installing dv-base"

    install_directories
    install_files
    initialise_config

    log_info "dv-base installation completed"
}

main "$@"
