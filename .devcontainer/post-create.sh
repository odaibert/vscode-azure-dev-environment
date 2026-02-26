#!/bin/bash

# Post-create script for GitHub Codespaces
# This script runs after the container is created

echo "🚀 Setting up Azure development environment..."

# Update package lists
echo "📦 Updating package lists..."
sudo apt-get update

# Install additional useful tools
echo "🔧 Installing additional tools..."
sudo apt-get install -y \
    curl \
    wget \
    git \
    jq \
    vim \
    nano \
    unzip

# Verify Azure CLI installation
echo "☁️ Verifying Azure CLI..."
az --version

# Verify Node.js installation
echo "📦 Verifying Node.js..."
node --version
npm --version

# Verify Python installation
echo "🐍 Verifying Python..."
python3 --version
pip3 --version

# Verify .NET installation
echo "💎 Verifying .NET..."
dotnet --version

# Install Azure Functions Core Tools (if not already installed)
if ! command -v func &> /dev/null; then
    echo "⚡ Installing Azure Functions Core Tools..."
    npm install -g azure-functions-core-tools@4 --unsafe-perm true
fi

# Configure git
echo "🔐 Configuring git..."
git config --global core.autocrlf input
git config --global init.defaultBranch main

# Install common npm packages globally
echo "📦 Installing common npm packages..."
npm install -g \
    typescript \
    ts-node \
    eslint \
    prettier

# Install common Python packages
echo "🐍 Installing common Python packages..."
pip3 install --upgrade pip
pip3 install \
    azure-functions \
    azure-identity \
    azure-storage-blob \
    azure-cosmos \
    requests \
    pytest \
    black \
    pylint

echo "✅ Setup complete! Your Azure development environment is ready."
echo ""
echo "Next steps:"
echo "  - Run 'az login' to authenticate with Azure"
echo "  - Start coding!"
