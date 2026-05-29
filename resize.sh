#!/usr/bin/env bash

if ! command -v magick >/dev/null 2>&1; then
    echo "ImageMagick not found, exiting"
    exit 1
fi

CALLINGFILENAME="$(basename "${0%.*}")"

WIDTH="$(basename "${CALLINGFILENAME}" | awk -F'[_.]' '{ print $2 }')"

if [ "${WIDTH}" -eq "${WIDTH}" ] >/dev/null 2>&1; then
    FORMAT="$(basename "${CALLINGFILENAME}" | awk -F'[_.]' '{ print $3 }')"
else
    FORMAT="$(basename "${CALLINGFILENAME}" | awk -F'[_.]' '{ print $2 }')"
    unset WIDTH
fi

if [[ -z "${FORMAT}" ]]; then
    FORMAT="jpg"
fi

if [[ -z "${WIDTH}" ]] && [[ -z "${FORMAT}" ]]; then
    echo "At least one of width or format must be specified"
    exit 1
fi

if [[ "${WIDTH}" =~ [a-zA-Z]+ ]]; then
    echo "Improper width specified: ${WIDTH}"
    exit 1
fi

if [[ "${FORMAT}" =~ [0-9]+ ]]; then
    echo "Improper format specified: ${FORMAT}"
    exit 1
fi

echo "Width: ${WIDTH}"
echo "Format: ${FORMAT}"

cd "$( dirname -- "$0"; )/Input" || exit 1

resize_image() {
    if [[ -f "${1}" ]]; then
        EXT="${2}"
        NOEXT="$(echo "${1}" | rev | cut -d'.' -f2- | rev)"
        if [[ -n "${WIDTH}" ]]; then
            magick "${1}" -resize "${WIDTH}"x "../Output/${NOEXT}_${WIDTH}.${FORMAT}"
        else
            magick "${1}" -resize "${WIDTH}"x "../Output/${NOEXT}_${WIDTH}.${FORMAT}"
        fi
    fi
}

shopt -s nocaseglob

for ext in jpg jpeg png heic webp avif tiff; do
    for file in *".${ext}"; do
        resize_image "${file}" "${ext}"
    done
done
