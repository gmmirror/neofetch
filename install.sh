#!/usr/bin/env bash

if [[ ! -d "${PREFIX}/opt" ]]; then
    command mkdir -p "${PREFIX}/opt"
fi

if [[ -d "${PREFIX}/opt/neofetch" ]]; then
    command rm -rf "${PREFIX}/opt/neofetch"
fi

if [[ -x "${PREFIX}/bin/neofetch" ]]; then
    command rm -f "${PREFIX}/bin/neofetch"
fi

command git clone --depth 1 \
    'https://github.com/dylanaraps/neofetch' \
    "${PREFIX}/opt/neofetch"

command chmod +x -R "${PREFIX}/opt/neofetch"
command ln -sf \
    "${PREFIX}/opt/neofetch/neofetch" \
    "${PREFIX}/bin/neofetch"