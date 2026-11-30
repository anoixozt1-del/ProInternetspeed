#!/bin/sh
set -e
APP_HOME=$(cd "$(dirname "$0")" && pwd)
if command -v gradle >/dev/null 2>&1; then
  exec gradle "$@"
fi
echo "Gradle CLI not found; please run 'gradle wrapper' or open in Android Studio."
exit 1
