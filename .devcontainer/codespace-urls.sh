#!/bin/bash
# Resolve DogLog Studio URLs for Codespaces HTTPS forwards.
sim_codespace_urls() {
  if [ "${CODESPACES:-}" = "true" ] && [ -n "${CODESPACE_NAME:-}" ]; then
    local domain="${GITHUB_CODESPACES_PORT_FORWARDING_DOMAIN:-app.github.dev}"
    SIM_NT_URL="wss://${CODESPACE_NAME}-5810.${domain}"
    SIM_CONTROLS_URL="wss://${CODESPACE_NAME}-3300.${domain}"
  else
    SIM_NT_URL="ws://localhost:5810"
    SIM_CONTROLS_URL="ws://localhost:3300"
  fi
}
