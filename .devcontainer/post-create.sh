#!/bin/bash
# Runtime (create): JDK settings and Gradle cache warmup.
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

# shellcheck source=codespace-urls.sh
source "${SCRIPT_DIR}/codespace-urls.sh"
sim_codespace_urls

if [ -n "${JAVA_HOME:-}" ] && [ -d "$JAVA_HOME" ]; then
  WPILIB_JDK="$JAVA_HOME"
else
  WPILIB_JDK="$(readlink -f "$(command -v java)" | sed 's|/bin/java$||')"
fi

merge_java_settings() {
  local settings_path="$1"
  mkdir -p "$(dirname "$settings_path")"
  python3 - "$settings_path" "$WPILIB_JDK" <<'PY'
import json, os, sys
path, jdk = sys.argv[1], sys.argv[2]
settings = {}
if os.path.exists(path):
    with open(path, encoding="utf-8") as f:
        try:
            settings = json.load(f)
        except json.JSONDecodeError:
            settings = {}
settings["java.jdt.ls.java.home"] = jdk
settings["java.configuration.runtimes"] = [
    {"name": "JavaSE-25", "path": jdk, "default": True}
]
with open(path, "w", encoding="utf-8") as f:
    json.dump(settings, f, indent=2)
    f.write("\n")
PY
}

# Keep container JDK paths out of the repo's .vscode/settings.json.
merge_java_settings "${HOME}/.vscode-server/data/User/settings.json"
if [ -d "${HOME}/.vscode-remote/data/User" ] || [ "${CODESPACES:-}" = "true" ]; then
  merge_java_settings "${HOME}/.vscode-remote/data/User/settings.json"
fi

rm -rf "${HOME}/.vscode-server/data/User/workspaceStorage/"*/redhat.java
rm -rf "${HOME}/.vscode-remote/data/User/workspaceStorage/"*/redhat.java

if [ -f gradlew ]; then
  chmod +x gradlew
  echo "Warming Gradle cache (first run downloads WPILib + vendor JARs)..."
  ./gradlew compileJava --no-daemon
fi

cat <<EOF

Unofficial WPILib Dev Container is ready.

  NetworkTables:    ${SIM_NT_URL}
  Build:            ./gradlew compileJava
  Sim:              ./gradlew run
                    or Command Palette → WPILib: Simulate Robot Code
  Sim controls:     ${SIM_CONTROLS_URL}
                    Enter this as the remote simulator controls URL in DogLog Studio.

The sim GUI is disabled; use DogLog Studio for simulator controls. Ports 5810
and 3300 are made public on Codespaces attach for remote connections.

EOF
