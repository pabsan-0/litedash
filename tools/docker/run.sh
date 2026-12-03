#!/usr/bin/env bash
# Runs the LiteDash dev image with the project mounted. Delete the image and volumes when done.
set -euo pipefail

here=$(cd "$(dirname "$0")" && pwd)
root=$(cd "$here/../.." && pwd)
image=litedash-dev

[ -e /dev/kvm ] || { echo "No /dev/kvm: the emulator needs KVM." >&2; exit 1; }
if ! docker image inspect "$image" >/dev/null 2>&1; then
    docker build -t "$image" "$here"
fi

devices=(--device=/dev/kvm)
[ -e /dev/dri ] && devices+=(--device=/dev/dri)

display=()
if [ -n "${DISPLAY:-}" ]; then
    display=(
        -v /tmp/.X11-unix:/tmp/.X11-unix
        -e "DISPLAY=$DISPLAY"
        -e XAUTHORITY=/tmp/.Xauthority
        -v "${XAUTHORITY:-$HOME/.Xauthority}:/tmp/.Xauthority:ro"
    )
fi

exec docker run --rm -it \
    "${devices[@]}" \
    "${display[@]}" \
    --shm-size=2g \
    -v "$root":/work \
    -v litedash-gradle:/gradle-home \
    -v litedash-android:/android-home \
    -w /work "$image"
