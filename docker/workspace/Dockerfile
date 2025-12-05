FROM mcr.microsoft.com/dotnet/sdk:8.0

RUN apt-get update && \
    apt-get install -y wget gnupg2 apt-transport-https curl git jq openssh-client unzip && \
    wget -q https://packages.microsoft.com/config/ubuntu/22.04/packages-microsoft-prod.deb && \
    dpkg -i packages-microsoft-prod.deb && \
    apt-get update && \
    apt-get install -y powershell && \
    apt-get clean && rm -rf /var/lib/apt/lists/*

RUN useradd -m -u 1000 -s /bin/bash coder
USER coder
WORKDIR /home/coder

RUN mkdir -p /home/coder/work /home/coder/.local/share/code-server/User

COPY --chown=coder:coder default-settings.json /home/coder/.local/share/code-server/User/settings.json
