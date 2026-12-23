#!/bin/sh
set -e

if [ -n "${XDG_RUNTIME_DIR:-}" ] && [ -n "${FLATPAK_ID:-}" ]; then
	export TMPDIR="${XDG_RUNTIME_DIR}/app/${FLATPAK_ID}"
	mkdir -p "${TMPDIR}"
fi

exec zypak-wrapper /app/main/jspaint "$@"
