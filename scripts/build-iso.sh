#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
RELENG_DIR="/usr/share/archiso/configs/releng"
OUT_DIR="${PROJECT_DIR}/out"

if [[ "${EUID}" -ne 0 ]]; then
    echo "Run this script as root (for example: sudo $0)." >&2
    exit 1
fi
if [[ ! -d "${RELENG_DIR}" ]]; then
    echo "Archiso releng profile not found. Install archiso on Arch Linux first." >&2
    exit 1
fi

BUILD_ROOT="$(mktemp -d -p "${PROJECT_DIR}" .build.XXXXXX)"
trap 'rm -rf -- "${BUILD_ROOT}"' EXIT
PROFILE_DIR="${BUILD_ROOT}/profile"
mkdir -p -- "${PROFILE_DIR}" "${OUT_DIR}"
cp -a "${RELENG_DIR}/." "${PROFILE_DIR}/"
cp -a "${PROJECT_DIR}/airootfs/." "${PROFILE_DIR}/airootfs/"
chmod 0755 "${PROFILE_DIR}/airootfs/usr/local/bin/femboyos-welcome"
mkdir -p "${PROFILE_DIR}/airootfs/etc/systemd/system/graphical.target.wants"
ln -sf /usr/lib/systemd/system/sddm.service \
    "${PROFILE_DIR}/airootfs/etc/systemd/system/graphical.target.wants/sddm.service"

# Add this remix's package selection without dropping Archiso's live packages.
cat "${PROJECT_DIR}/packages.x86_64" >> "${PROFILE_DIR}/packages.x86_64"

# Give the generated ISO its own recognizable identity.
sed -i \
    -e 's/^iso_name=.*/iso_name="femboyos"/' \
    -e 's/^iso_label=.*/iso_label="FEMBOYOS_$(date +%Y%m)"/' \
    -e 's/^iso_publisher=.*/iso_publisher="FemboyOS community remix"/' \
    -e 's/^iso_application=.*/iso_application="FemboyOS Arch Linux live image"/' \
    "${PROFILE_DIR}/profiledef.sh"

mkarchiso -v -w "${BUILD_ROOT}/work" -o "${OUT_DIR}" "${PROFILE_DIR}"
echo "ISO build finished. Artifacts are in ${OUT_DIR}."
