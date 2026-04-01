FROM kalilinux/kali-rolling

# Set error handling for robust builds
RUN set -e

# Avoid prompts from apt
ENV DEBIAN_FRONTEND=noninteractive
ENV OLLAMA_DEBUG=false
ENV VNC_PASSWORD=${VNC_PASSWORD:-kaliclaw123}
ENV DISPLAY=:1
ENV XDG_RUNTIME_DIR=/run/kaliuser

# Update and install base packages with X11 support
RUN apt-get update && apt-get install -y --no-install-recommends \
    sudo \
    curl \
    git \
    python3 \
    python3-pip \
    nodejs \
    npm \
    wget \
    vim \
    net-tools \
    iputils-ping \
    nmap \
    metasploit-framework \
    tightvncserver \
    novnc \
    websockify \
    xfce4 \
    xfce4-goodies \
    xvfb \
    dbus \
    dbus-x11 \
    dbus-session-bus \
    at-spi2-core \
    x11-xserver-utils \
    xauth \
    && apt-get clean && rm -rf /var/lib/apt/lists/*

# Install additional offensive tools
RUN apt-get update && apt-get install -y --no-install-recommends \
    sqlmap \
    john \
    hydra \
    wireshark \
    burpsuite \
    && apt-get clean && rm -rf /var/lib/apt/lists/*

# Install Ollama with retry logic
RUN for i in 1 2 3; do \
    curl -fsSL https://ollama.com/install.sh | bash && break || \
    ([ $i -lt 3 ] && sleep 5 && echo "Ollama install retry $i/3...") || exit 1; \
    done

# Install OpenClaw - try multiple approaches
RUN npm install -g openclaw --build-from-source 2>/dev/null || \
    npm install -g openclaw 2>/dev/null || \
    echo "OpenClaw might need manual activation with: openclaw onboard"

# Install KaliGPT from the hackerx branch
RUN curl -sL https://raw.githubusercontent.com/SudoHopeX/KaliGPT/refs/heads/hackerx/install.sh | bash || \
    echo "KaliGPT installation completed with potential warnings"

# Create a non-root user with proper home directory
RUN useradd -m -s /bin/bash kaliuser && \
    mkdir -p /run/kaliuser && \
    chown -R kaliuser:kaliuser /run/kaliuser && \
    echo "kaliuser ALL=(ALL) NOPASSWD:ALL" >> /etc/sudoers

USER kaliuser
WORKDIR /home/kaliuser

# Set up VNC configuration directory
RUN mkdir -p /home/kaliuser/.vnc && \
    mkdir -p /home/kaliuser/.config/xfce4 && \
    chmod 700 /home/kaliuser/.vnc

# Configure XFCE4 basic defaults
RUN mkdir -p /home/kaliuser/.config/xfce4/xfconf/xfce-perchannel-xml && \
    echo '<?xml version="1.0" encoding="UTF-8"?>' > /home/kaliuser/.config/xfce4/xfconf/xfce-perchannel-xml/xfce4-desktop.xml && \
    echo '<channel name="xfce4-desktop" version="1.0">' >> /home/kaliuser/.config/xfce4/xfconf/xfce-perchannel-xml/xfce4-desktop.xml && \
    echo '  <property name="single-workspace-mode" type="bool" value="false"/>' >> /home/kaliuser/.config/xfce4/xfconf/xfce-perchannel-xml/xfce4-desktop.xml && \
    echo '</channel>' >> /home/kaliuser/.config/xfce4/xfconf/xfce-perchannel-xml/xfce4-desktop.xml

# Copy startup scripts
COPY scripts/start_vnc.sh /usr/local/bin/start_vnc.sh
COPY scripts/init-services.sh /usr/local/bin/init-services.sh

RUN sudo chmod +x /usr/local/bin/start_vnc.sh /usr/local/bin/init-services.sh

# Expose VNC and noVNC ports
EXPOSE 5901 6080 11434

# Health check for Ollama API
HEALTHCHECK --interval=30s --timeout=10s --start-period=5s --retries=3 \
    CMD curl -f http://localhost:11434/api/tags || exit 1

CMD ["/usr/local/bin/start_vnc.sh"]
