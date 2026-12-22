#!/bin/sh
# Builds the static Program Genie folder into dist/program-genie
set -e
cd "$(dirname "$0")"
OUT=dist/program-genie
NOTE='/* Program Genie. Copyright (c) 2026 PortSRC LLC. CPAL-1.0, see LICENSE.txt. Copies must show the PortSRC credit at start. Third-party notices: assets/licenses.txt */'
rm -rf dist && mkdir -p $OUT/assets
npx esbuild src/main.js --bundle --minify --format=iife --target=es2019 --legal-comments=none --banner:js="$NOTE" --outfile=$OUT/assets/app.js
npx esbuild src/start.js --minify --format=iife --target=es2019 --banner:js="$NOTE" --outfile=$OUT/assets/start.js
npx esbuild src/styles.css --minify --outfile=$OUT/assets/app.css
cp public/assets/* $OUT/assets/
mkdir -p $OUT/skills/portsrc-program-genie-ai-skill
cp public/skills/portsrc-program-genie-ai-skill/SKILL.md $OUT/skills/portsrc-program-genie-ai-skill/SKILL.md
cp public/skills/portsrc-program-genie-ai-skill/SKILL.md $OUT/skills/portsrc-program-genie-ai-skill/SKILL.txt
cp LICENSE $OUT/LICENSE.txt
node tools/make-ai-files.mjs $OUT
