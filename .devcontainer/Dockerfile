FROM kalilinux/kali-rolling

# Avoid prompts from apt
ENV DEBIAN_FRONTEND=noninteractive

# Update and install basic tools
RUN apt-get update && apt-get install -y \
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
    dbus-x11 \
    x11-xserver-utils \
    && apt-get clean

# Install Ollama
RUN curl -fsSL https://ollama.com/install.sh | sh

# Install OpenClaw
RUN npm install -g openclaw@latest

# Install KaliGPT
RUN curl -sL https://raw.githubusercontent.com/SudoHopeX/KaliGPT/refs/heads/hackerx/install.sh | bash

# Create a non-root user
RUN useradd -m -s /bin/bash kaliuser && \
    echo "kaliuser ALL=(ALL) NOPASSWD:ALL" >> /etc/sudoers

USER kaliuser
WORKDIR /home/kaliuser

# Set up VNC
RUN mkdir -p /home/kaliuser/.vnc && \
    echo "password" | vncpasswd -f > /home/kaliuser/.vnc/passwd && \
    chmod 600 /home/kaliuser/.vnc/passwd

# Expose VNC and noVNC ports
EXPOSE 5901 6080

# Set up entrypoint script
COPY scripts/start_vnc.sh /usr/local/bin/start_vnc.sh
RUN sudo chmod +x /usr/local/bin/start_vnc.sh

CMD ["/usr/local/bin/start_vnc.sh"]

# Install additional offensive tools
RUN sudo apt-get install -y \
    sqlmap \
    john \
    hydra \
    wireshark \
    burpsuite \
    && apt-get clean
