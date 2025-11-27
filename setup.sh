#!/bin/bash



# Configurar git
read -p "Introduce tu nombre para Git: " git_name
read -p "Introduce tu email para Git: " git_email

git config --global user.name "$git_name"
git config --global user.email "$git_email"

code --install-extension ritwickdey.liveserv
code --install-extension hilalh.hyper-dracula-vscode-theme


sudo apt install -y curl build-essential xdotool git meson ninja-build autoconf automake \

sudo snap install --clasic code

sudo apt install -y wget || true
sudo apt install -y xclip || true
sudo apt install -y htop || true
# sudo apt install -y chromium || true
sudo apt install -y sqlite3 || true
sudo apt install -y eza || true
sudo apt install -y npm || true
sudo apt install -y nodejs || true
sudo apt install -y micro || true
sudo apt install -y yq || true
sudo apt install -y jq || true
sudo apt install -y csvkit || true
sudo apt install -y httpie || true
sudo apt install -y lazygit || true
sudo apt install -y tree || true
sudo apt install -y tor || true
sudo apt install -y torsocks || true
sudo apt install -y proxychains || true
sudo apt install -y nmap || true
sudo apt install -y arandr || true

(type -p wget >/dev/null || (sudo apt update && sudo apt install wget -y)) \
	&& sudo mkdir -p -m 755 /etc/apt/keyrings \
	&& out=$(mktemp) && wget -nv -O$out https://cli.github.com/packages/githubcli-archive-keyring.gpg \
	&& cat $out | sudo tee /etc/apt/keyrings/githubcli-archive-keyring.gpg > /dev/null \
	&& sudo chmod go+r /etc/apt/keyrings/githubcli-archive-keyring.gpg \
	&& sudo mkdir -p -m 755 /etc/apt/sources.list.d \
	&& echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/githubcli-archive-keyring.gpg] https://cli.github.com/packages stable main" | sudo tee /etc/apt/sources.list.d/github-cli.list > /dev/null \
	&& sudo apt update \
	&& sudo apt install gh -y

    cp .bashrc ~ 