#!/bin/sh
# Checks that painting on all cores gives the same pictures as painting on one.
# It uses the package's own Swift files, outside MapKit and Flutter. Needs a Mac.
#
#   packages/world_globe/tool/check_painting.sh
set -eu
package=$(cd "$(dirname "$0")/.." && pwd)
sources="$package/darwin/world_globe/Sources/world_globe"
build=$(mktemp -d)
trap 'rm -rf "$build"' EXIT
cp "$package/tool/check_painting.swift" "$build/main.swift"
swiftc -O -o "$build/check" "$build/main.swift" "$sources/Land.swift" "$sources/LandOverlay.swift"
"$build/check" "$package/../../assets/map/world.json"
