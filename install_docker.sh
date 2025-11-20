#!/bin/bash
# =============================================
# 一键安装 Docker + Docker Compose（最新）
# 适用于：Ubuntu 20.04 / 22.04 / 24.04
# =============================================

echo ">>> 更新系统源..."
sudo apt update -y

echo ">>> 安装依赖..."
sudo apt install -y \
    ca-certificates \
    curl \
    gnupg \
    lsb-release

echo ">>> 添加 Docker 官方 GPG Key..."
sudo mkdir -p /etc/apt/keyrings
sudo rm -f /etc/apt/keyrings/docker.gpg
curl -fsSL https://download.docker.com/linux/ubuntu/gpg \
  | sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg

echo ">>> 添加 Docker 软件源..."
echo \
  "deb [arch=$(dpkg --print-architecture) \
  signed-by=/etc/apt/keyrings/docker.gpg] \
  https://download.docker.com/linux/ubuntu \
  $(lsb_release -cs) stable" \
  | sudo tee /etc/apt/sources.list.d/docker.list > /dev/null

echo ">>> 更新源并安装 Docker..."
sudo apt update -y
sudo apt install -y docker-ce docker-ce-cli containerd.io docker-compose-plugin

echo ">>> 启动 Docker 并设置开机自启..."
sudo systemctl enable docker
sudo systemctl start docker

echo ">>> 将当前用户加入 docker 组（需要重新登录生效）..."
sudo usermod -aG docker $USER

echo ">>> 检查 Docker 版本..."
docker --version || true

echo ">>> 检查 Docker Compose 版本..."
docker compose version || true

echo "==============================================="
echo "🎉 Docker + Docker Compose 安装完成！"
echo "⚠️ 请退出终端并重新登录一次，使 docker 组权限生效"
echo "==============================================="
