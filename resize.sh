#!/usr/bin/env bash

if ! command -v magick >/dev/null 2>&1; then
    echo "ImageMagick not found, exiting"
    exit 1
fi

WIDTH="$(basename "${0}" | awk -F'[_.]' '{ print $2 }')"

cd "$( dirname -- "$0"; )/Input" || exit 1

resize_image() {
    if [[ -f "${1}" ]]; then
        EXT="${2}"
        NOEXT="$(echo "${1}" | rev | cut -d'.' -f2- | rev)"
        magick "${1}" -resize "${WIDTH}"x "../Output/${NOEXT}_${WIDTH}.jpg"
    fi
}

shopt -s nocaseglob

for ext in jpg jpeg png heic webp avif; do
    for file in *".${ext}"; do
        resize_image "${file}" "${ext}"
    done
done
