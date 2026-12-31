#!/bin/bash
# On Codespaces, register the WPILib VSIX (postCreate runs before `code`
# exists; the Dockerfile already unpacks the extension for local Dev Containers).
set -euo pipefail

# shellcheck source=codespace-urls.sh
source "$(cd "$(dirname "$0")" && pwd)/codespace-urls.sh"
sim_codespace_urls

cat <<EOF

DogLog Studio NetworkTables: ${SIM_NT_URL}
DogLog Studio simulator controls: ${SIM_CONTROLS_URL}
  Port 3300 must be public for remote controls.

EOF

if [ "${CODESPACES:-}" != "true" ]; then
  exit 0
fi

# portsAttributes.visibility is ignored by Codespaces; set ports public at runtime.
echo "Making NetworkTables port 5810 public..."
gh codespace ports visibility 5810:public -c "$CODESPACE_NAME" || \
  echo "Warning: could not set 5810 public; toggle it in the Ports panel."
echo "Making simulator controls port 3300 public..."
gh codespace ports visibility 3300:public -c "$CODESPACE_NAME" || \
  echo "Warning: could not set 3300 public; toggle it in the Ports panel."

WPILIB_VSIX_VERSION="2027.0.0-alpha-8"
echo "Installing WPILib VS Code extension ${WPILIB_VSIX_VERSION}..."
wget -q "https://github.com/wpilibsuite/vscode-wpilib/releases/download/v${WPILIB_VSIX_VERSION}/vscode-wpilib-${WPILIB_VSIX_VERSION}.vsix" \
  -O /tmp/vscode-wpilib.vsix
code --install-extension /tmp/vscode-wpilib.vsix --force
rm -f /tmp/vscode-wpilib.vsix
