#!/bin/sh
set -eu
cd "$CI_PRIMARY_REPOSITORY_PATH"
mkdir -p dev
echo "$GOOGLE_PLIST_PROD_BASE64" | base64 --decode > src/GoogleService-Info.plist
echo "$GOOGLE_PLIST_DEV_BASE64" | base64 --decode > dev/GoogleService-Info.plist
