#!/usr/bin/env bash
set -euo pipefail

FLUTTER_VERSION="3.41.5"
FLUTTER_ROOT="${HOME}/.flutter-sdk-${FLUTTER_VERSION}"

if [[ ! -x "${FLUTTER_ROOT}/bin/flutter" ]]; then
  git clone --depth 1 --branch "${FLUTTER_VERSION}" \
    https://github.com/flutter/flutter.git "${FLUTTER_ROOT}"
fi

export CI=true
export FLUTTER_SUPPRESS_ANALYTICS=true
export PATH="${FLUTTER_ROOT}/bin:${PATH}"

flutter --version
flutter pub get
flutter build web --release
