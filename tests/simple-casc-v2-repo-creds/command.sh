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
    -r 'my-nexus3' \
    -l 'nexus3' \
    -U 'https://nexus.example.com/repository/plugins' \
    -k 'my-repo-cred' \
    -n "\${REPO_USER}" \
    -P "\${REPO_PASSWORD}"
