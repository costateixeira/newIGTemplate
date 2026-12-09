#!/bin/sh
# Copies the template into the local FHIR package cache as fhir.experimental.template#dev,
# so that an IG can use it with: template = fhir.experimental.template#dev
set -e
src="$(cd "$(dirname "$0")" && pwd)"
dest="$HOME/.fhir/packages/fhir.experimental.template#dev"
rm -rf "$dest"
mkdir -p "$dest/package"
cp "$src/package/package.json" "$dest/package/"
cp "$src/config.json" "$dest/"
for d in config content data includes layouts liquid scripts translations; do
  cp -R "$src/$d" "$dest/$d"
done
find "$dest" -name '.index.*' -delete
echo "Installed in $dest"
