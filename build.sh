#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

if [[ ! -f TaskManager.cpp || ! -f app_icon.rc ]]; then
    echo "[ERROR] TaskManager.cpp or app_icon.rc is missing." >&2
    exit 1
fi
if [[ ! -f icon.ico ]]; then
    echo "[ERROR] icon.ico is missing. Put it beside build.sh." >&2
    exit 1
fi
command -v windres >/dev/null 2>&1 || {
    echo "[ERROR] windres was not found. Install the UCRT64 binutils package." >&2
    exit 1
}

resource_object="app_icon_resource.o"
trap 'rm -f "$resource_object"' EXIT
windres -i app_icon.rc -o "$resource_object" --output-format=coff
g++ -std=c++11 -O2 -Wall -Wextra \
    -finput-charset=UTF-8 -fexec-charset=UTF-8 -mwindows \
    TaskManager.cpp "$resource_object" -o PersianTaskManager.exe \
    -lcomctl32 -lshell32 -ladvapi32 -luser32 -lgdi32
printf '\nBuild successful: %s/PersianTaskManager.exe\n' "$PWD"
