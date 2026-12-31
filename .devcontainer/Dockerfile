# Microsoft Java 25 on Debian Trixie: Codespaces-ready (vscode user) and the
# 2027 WPILib native ABI (glibc 2.41). WPILib's own debian-base image is a CI
# compiler toolchain for building allwpilib, not a team workspace — we copy
# use the devcontainer image as the workspace base.
FROM mcr.microsoft.com/devcontainers/java:25-trixie

USER root

# Keep the simulation native dependencies; desktop dashboards are not installed.
RUN apt-get update && apt-get install -y --no-install-recommends \
        ca-certificates \
        wget \
        unzip \
        python3 \
        libgl1 \
        libglu1-mesa \
        libegl1 \
        libgles2 \
        libgl1-mesa-dri \
        libglx-mesa0 \
        libgbm1 \
        libdrm2 \
        libvulkan1 \
        mesa-vulkan-drivers \
        libsdl3-0 \
        libsdl2-2.0-0 \
        libx11-6 \
        libxext6 \
        libxrender1 \
        libxrandr2 \
        libxinerama1 \
        libxi6 \
        libxcursor1 \
        libxxf86vm1 \
        libx11-xcb1 \
        libxss1 \
    && rm -rf /var/lib/apt/lists/*

# WPILib is not on the Marketplace ("use the installer"). Pre-extract the VSIX
# so local Dev Containers have the files before VS Code Server scans extensions.
# Codespaces still needs `code --install-extension` in post-attach.sh.
ARG WPILIB_VSIX_VERSION=2027.0.0-alpha-8
RUN EXT_DIR=/home/vscode/.vscode-server/extensions/wpilibsuite.vscode-wpilib-${WPILIB_VSIX_VERSION} \
    && mkdir -p "$EXT_DIR" \
    && wget -q "https://github.com/wpilibsuite/vscode-wpilib/releases/download/v${WPILIB_VSIX_VERSION}/vscode-wpilib-${WPILIB_VSIX_VERSION}.vsix" \
        -O /tmp/vscode-wpilib.vsix \
    && unzip -q /tmp/vscode-wpilib.vsix 'extension/*' -d /tmp/vscode-wpilib-unpack \
    && cp -r /tmp/vscode-wpilib-unpack/extension/. "$EXT_DIR/" \
    && chown -R vscode:vscode /home/vscode/.vscode-server \
    && rm -rf /tmp/vscode-wpilib-unpack /tmp/vscode-wpilib.vsix

# Lifecycle scripts: other projects reference the published image and do
# not need a local copy of these files.
COPY post-create.sh post-attach.sh codespace-urls.sh \
     /usr/local/share/wpilib-dc/
RUN chmod +x /usr/local/share/wpilib-dc/*.sh

USER vscode

# Provide the WPILib installer layout expected by the extension and GradleRIO.
RUN mkdir -p /home/vscode/.local/share/wpilib/2027_alpha8/maven \
    && jdk="$(dirname "$(dirname "$(readlink -f "$(command -v java)")")")" \
    && ln -s "$jdk" /home/vscode/.local/share/wpilib/2027_alpha8/jdk
