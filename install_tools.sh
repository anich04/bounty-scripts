#!/usr/bin/env bash
set -euo pipefail

if [[ "$(id -u)" -ne 0 ]]; then
  echo "Run as: sudo ./install_tools.sh"
  exit 1
fi

apt update && apt -y full-upgrade
apt install -y git curl wget unzip jq build-essential python3 python3-pip python3-venv ruby-full nmap snapd
apt install -y default-jre
apt install -y netcat-openbsd

if ! command -v go >/dev/null; then
  apt install -y golang
fi

GOBIN_DIR="$(go env GOPATH 2>/dev/null || echo /root/go)/bin"
echo "export PATH=\$PATH:$GOBIN_DIR" >> /etc/profile
export PATH="$PATH:$GOBIN_DIR"

pip3 install --upgrade pip setuptools wheel

TOOLS_DIR=/opt/bounty-tools
mkdir -p "$TOOLS_DIR"
cd "$TOOLS_DIR"

if [[ ! -d SecLists ]]; then
  git clone https://github.com/danielmiessler/SecLists.git
fi

GO_INSTALL(){
  go install "$1@latest" || true
}

GO_INSTALL github.com/projectdiscovery/subfinder/v2/cmd/subfinder
GO_INSTALL github.com/projectdiscovery/naabu/v2/cmd/naabu
GO_INSTALL github.com/projectdiscovery/httpx/cmd/httpx
GO_INSTALL github.com/projectdiscovery/dnsx/cmd/dnsx
GO_INSTALL github.com/projectdiscovery/nuclei/v2/cmd/nuclei
GO_INSTALL github.com/projectdiscovery/katana/cmd/katana
GO_INSTALL github.com/ffuf/ffuf

apt install -y amass

wget -q https://github.com/Findomain/Findomain/releases/latest/download/findomain-linux -O /usr/local/bin/findomain
chmod +x /usr/local/bin/findomain

apt install -y gobuster nikto whatweb

if [[ ! -d /opt/sqlmap ]]; then
  git clone --depth 1 https://github.com/sqlmapproject/sqlmap.git /opt/sqlmap
  ln -sf /opt/sqlmap/sqlmap.py /usr/local/bin/sqlmap
fi

GO_INSTALL github.com/hahwul/dalfox/v2
pip3 install git+https://github.com/s0md3v/XSStrike.git
pip3 install paramspider

GO_INSTALL github.com/hakluke/hakrawler
GO_INSTALL github.com/lc/gau
GO_INSTALL github.com/tomnomnom/waybackurls

git clone https://github.com/maurosoria/dirsearch.git /opt/dirsearch
ln -sf /opt/dirsearch/dirsearch.py /usr/local/bin/dirsearch

pip3 install wfuzz

git clone https://github.com/projectdiscovery/nuclei-templates.git "$TOOLS_DIR/nuclei-templates"

GO_INSTALL github.com/zricethezav/gitleaks/v8
apt install -y trivy || true
gem install wpscan || true
pip3 install awscli

GO_INSTALL github.com/assetnote/kiterunner/cmd/kiterunner

echo "[*] DONE. Restart terminal or run: source /etc/profile"
