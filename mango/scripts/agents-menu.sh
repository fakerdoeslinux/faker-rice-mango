#!/usr/bin/env bash
# Super+Ctrl+X — agents / AI tools available on this machine.
set -uo pipefail
. "$(dirname "$(readlink -f "$0")")/lib.sh"

entries=()
have herdr      && entries+=("herdr (Super+Ctrl+Return)")
have opencode   && entries+=("opencode")
have claude     && entries+=("claude")
have codex      && entries+=("codex")
have ollama     && entries+=("ollama")
have aichat     && entries+=("aichat")
entries+=("Open ChatGPT" "Open Grok" "Open Claude")

choice=$(printf '%s\n' "${entries[@]}" "Cancel" | mango_menu "agents") || exit 0
case "$choice" in
    herdr*)  exec foot -e herdr ;;
    opencode) exec foot -e opencode ;;
    claude)  exec foot -e claude ;;
    codex)   exec foot -e codex ;;
    ollama)  exec foot -e ollama run llama3 ;;
    aichat)  exec foot -e aichat ;;
    "Open ChatGPT") exec xdg-open https://chatgpt.com ;;
    "Open Grok")    exec xdg-open https://grok.com ;;
    "Open Claude")  exec xdg-open https://claude.ai ;;
esac
