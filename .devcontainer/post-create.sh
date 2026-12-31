#!/bin/bash
# Runtime (create): Gradle cache warmup.
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

# shellcheck source=codespace-urls.sh
source "${SCRIPT_DIR}/codespace-urls.sh"
sim_codespace_urls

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
