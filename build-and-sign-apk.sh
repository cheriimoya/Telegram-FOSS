#!/usr/bin/env nix-shell
#!nix-shell -i bash -p apksigner

set -e

MG_BUILD_TAG="${MG_BUILD_TAG:-$(git describe --tags --abbrev=0)}"

docker build --tag mercurygram .
docker run --rm \
    -e ORG_GRADLE_PROJECT_MG_BUILD_TAG="$MG_BUILD_TAG" \
    -e GIT_CONFIG_COUNT=1 -e GIT_CONFIG_KEY_0=safe.directory -e GIT_CONFIG_VALUE_0='*' \
    -v $PWD:/home/source -v mercurygram-build-cache:/home/gradle mercurygram
cp TMessagesProj/build/outputs/apk/afat/release/app.apk telegram.apk
apksigner sign --ks debug.keystore --ks-key-alias android telegram.apk
