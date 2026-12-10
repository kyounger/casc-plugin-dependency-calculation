#!/usr/bin/env bash

set -eu
cd "$(cd "$(dirname "$0")" && pwd)"

"${RUN_CMD}" \
    -2 \
    -v '2.387.3.5' \
    -t mm \
    -f "source-plugins.yaml" \
    -F "actual/plugins.yaml" \
    -c "actual/plugin-catalog.yaml" \
    -C "actual/plugin-catalog-offline.yaml" \
    -s \
    -g "actual/plugins-minimal-for-generation-only.yaml" \
    -G "actual/plugins-minimal.yaml" \
    -D 'http://plugin-catalog/plugins/PNAME/PVERSION/PNAME.hpi' \
    -k 'my-url-cred' \
    -n "\${REPO_USER}" \
    -P "\${REPO_PASSWORD}"
