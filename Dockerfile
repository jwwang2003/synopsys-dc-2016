############################
# Synopsys DC 2016 + SCL (FlexLM) base
############################
FROM ubuntu:16.04

ARG UBUNTU_MIRROR=http://kr.archive.ubuntu.com/ubuntu
ENV DEBIAN_FRONTEND=noninteractive

# --- APT sources + core dependencies ---
RUN set -eux; \
    printf '%s\n' \
      "deb ${UBUNTU_MIRROR} xenial main restricted universe multiverse" \
      "deb ${UBUNTU_MIRROR} xenial-updates main restricted universe multiverse" \
      "deb ${UBUNTU_MIRROR} xenial-backports main restricted universe multiverse" \
      "deb ${UBUNTU_MIRROR} xenial-security main restricted universe multiverse" \
      > /etc/apt/sources.list; \
    rm -rf /var/lib/apt/lists/*; \
    apt-get clean; \
    apt-get update -o Acquire::Retries=5 -o Acquire::http::No-Cache=true -o Acquire::https::No-Cache=true; \
    \
    # base deps + ifconfig (net-tools) + useful helpers + sudo
    apt-get install -y --no-install-recommends \
      ca-certificates \
      csh tcsh perl \
      net-tools \
      procps \
      iproute2 \
      sed coreutils \
      xz-utils unzip \
      lsb \
      sudo \
      libxss1 libsm6 libice6 libxft2 \
      libjpeg62 libtiff5 libmng2 \
      xserver-xorg-video-dummy xserver-xorg-input-void xserver-xorg-core \
      xinit x11-xserver-utils \
      libpng12-0; \
    \
    # 32-bit runtime for older FlexLM bits (lmhostid/snpslmd etc.)
    dpkg --add-architecture i386; \
    rm -rf /var/lib/apt/lists/*; \
    apt-get clean; \
    apt-get update -o Acquire::Retries=5 -o Acquire::http::No-Cache=true -o Acquire::https::No-Cache=true; \
    apt-get install -y --no-install-recommends \
      libc6:i386 libgcc1:i386 libstdc++6:i386 \
      gcc make libc6-dev gcc-multilib libc6-dev-i386; \
    \
    rm -rf /var/lib/apt/lists/*

# Some Synopsys binaries look for older SONAMEs
RUN set -eux; \
    ln -sf /usr/lib/x86_64-linux-gnu/libtiff.so.5 /usr/lib/x86_64-linux-gnu/libtiff.so.3; \
    ln -sf /usr/lib/x86_64-linux-gnu/libmng.so.2  /usr/lib/x86_64-linux-gnu/libmng.so.1; \
    update-alternatives --install /bin/sh sh /bin/bash 20

# ---- Users / dirs / permissions ----
# Create a non-root user with passwordless sudo for convenience,
# license server will run as this user by default.
ARG SYN_USER=synopsys
ARG SYN_UID=1000
ARG SYN_GID=1000

RUN set -eux; \
    groupadd -g "${SYN_GID}" "${SYN_USER}"; \
    useradd -m -u "${SYN_UID}" -g "${SYN_GID}" -s /bin/bash "${SYN_USER}"; \
    \
    # passwordless sudo
    echo "${SYN_USER} ALL=(ALL) NOPASSWD:ALL" > /etc/sudoers.d/90-"${SYN_USER}"; \
    chmod 0440 /etc/sudoers.d/90-"${SYN_USER}"; \
    \
    # Synopsys + FlexLM conventions
    mkdir -p \
      /usr/synopsys \
      /usr/synopsys/scl/license \
      /usr/local/flexlm/licenses \
      /usr/local/flexlm/logs \
      /usr/tmp/.flexlm \
      /licenses; \
    \
    # Permissions
    chmod 1777 /usr/tmp /usr/tmp/.flexlm; \
    chmod 755 \
      /usr/synopsys/scl/license \
      /usr/local/flexlm \
      /usr/local/flexlm/licenses \
      /usr/local/flexlm/logs \
      /licenses; \
    \
    # Make runtime-writable dirs owned by non-root user
    chown -R "${SYN_USER}:${SYN_USER}" \
      /usr/synopsys \
      /home/"${SYN_USER}" \
      /usr/local/flexlm/licenses \
      /usr/local/flexlm/logs \
      /usr/tmp/.flexlm \
      /licenses

# Copy installer folder into the container
COPY installer_files /usr/synopsys/installer

# Run Synopsys installer (root installs into /usr/synopsys)
# Extract all the installer files (.spf, etc.) the designated source folder (the installer auto-detects from this folder)
RUN set -eux; \
    chmod 755 /usr/synopsys/installer/Installer3.2/SynopsysInstaller_v3.2.run; \
    /usr/synopsys/installer/Installer3.2/SynopsysInstaller_v3.2.run -d /usr/synopsys/installer; \
    echo "yes" | USER=docker \
      /usr/synopsys/installer/batch_installer \
        -install_as_root \
        -source /usr/synopsys/installer \
        -target /usr/synopsys \
        -allprods; \
    \
    # Make sure non-root user can read/execute installed tree
    chown -R "${SYN_USER}:${SYN_USER}" /usr/synopsys; \
    find /usr/synopsys -type d -exec chmod 755 {} \;; \
    find /usr/synopsys -type f -exec chmod a+r {} \;; \
    find /usr/synopsys -type f -name "*.sh" -exec chmod a+rx {} \;; \
    true

# --- snpslmd inode hack (LD_PRELOAD) ---
# IMPORTANT: snpslmd is 32-bit (i86_lsb), so build hack as 32-bit (-m32).
COPY snpslmd-hack.c /usr/local/src/snpslmd-hack.c

RUN set -eux; \
    gcc -m32 -shared -fPIC -ldl /usr/local/src/snpslmd-hack.c -o /usr/local/lib/snpslmd-hack.so; \
    chmod 0644 /usr/local/lib/snpslmd-hack.so; \
    file /usr/local/lib/snpslmd-hack.so | grep -i "ELF 32-bit"; \
    \
    SNPS="/usr/synopsys/scl/11.9/linux/bin/snpslmd"; \
    test -e "$SNPS"; \
    if [ ! -e "${SNPS}.real" ]; then mv -f "$SNPS" "${SNPS}.real"; fi; \
    printf '%s\n' \
      '#!/bin/sh' \
      'export LD_PRELOAD=/usr/local/lib/snpslmd-hack.so${LD_PRELOAD:+:$LD_PRELOAD}' \
      'exec /usr/synopsys/scl/11.9/linux/bin/snpslmd.real "$@"' \
      > "$SNPS"; \
    chmod 0755 "$SNPS"; \
    rm -rf /var/lib/apt/lists/* /usr/local/src/snpslmd-hack.c

# License env
# ENV LM_LICENSE_FILE=/usr/local/flexlm/licenses/license.dat
# ENV SNPSLMD_LICENSE_FILE=/usr/local/flexlm/licenses/license.dat
ENV PATH=/usr/synopsys/scl/11.9/linux/bin:$PATH

# DC compiler
ENV PATH=/usr/synopsys/syn/L-2016.03-SP1/linux64/syn/bin:$PATH

# Entrypoint
COPY docker-entrypoint.sh /usr/local/bin/docker-entrypoint.sh
RUN chmod 755 /usr/local/bin/docker-entrypoint.sh

# Default to non-root at runtime (license server will be started as synopsys)
# The license server cannot run normally as root
USER synopsys

ENV LM_LICENSE_FILE=27000@localhost
ENV SNPSLMD_LICENSE_FILE=27000@localhost
WORKDIR /home/synopsys

ENTRYPOINT ["/usr/local/bin/docker-entrypoint.sh"]
CMD ["bash"]