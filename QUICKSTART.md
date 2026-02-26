# Quick Start Guide

Get up and running with synchronized VS Code environments across multiple devices in under 5 minutes.

## 🚀 Choose your path

### Path 1: Settings Sync only (Fastest - 2 minutes)

Perfect if you just want to sync VS Code across your own devices.

1. Open VS Code on your primary device
2. Press `F1` or `Ctrl+Shift+P` (Windows/Linux) / `Cmd+Shift+P` (macOS)
3. Type: `Settings Sync: Turn On`
4. Sign in with Microsoft or GitHub
5. Choose what to sync (keep all checked)
6. Repeat steps 1-4 on your other devices

✅ **Done!** Your settings, extensions, and preferences are now synchronized.

**Next:** Read the full [Settings Sync Guide](docs/settings-sync-guide.md) for advanced features.

---

### Path 2: Codespaces for cloud development (5 minutes)

Perfect if you want to code from anywhere with just a browser.

1. **Fork this repository** to your GitHub account
   - Click the "Fork" button at the top of this page

2. **Create a Codespace**
   - On your forked repo, click the green **Code** button
   - Select the **Codespaces** tab
   - Click **Create codespace on main**

3. **Wait for setup** (1-2 minutes)
   - Your codespace is being created with Azure tools pre-installed

4. **Start coding!**
   - Azure CLI, Node.js, Python, .NET, and Docker are ready
   - All Azure VS Code extensions are installed
   - Run `az login --use-device-code` to authenticate with Azure

✅ **Done!** You now have a cloud-based development environment.

**Next:** Read the full [Codespaces Guide](docs/codespaces-guide.md) for advanced features.

---

## 🎯 What you get

### With Settings Sync
- ✅ Same extensions on all devices
- ✅ Same settings and preferences
- ✅ Same keyboard shortcuts
- ✅ Same code snippets
- ✅ Works offline once synced

### With Codespaces
- ✅ Everything from Settings Sync
- ✅ Azure CLI pre-installed
- ✅ Node.js, Python, .NET ready to go
- ✅ Docker support
- ✅ Access from any device with a browser
- ✅ Up to 60 hours free per month

## 💡 Common scenarios

### Scenario 1: Two laptops (home + office)
**Solution:** Settings Sync
- Enable on both laptops
- Install an extension on one → automatically installs on the other
- Change a setting → syncs everywhere

### Scenario 2: Windows + macOS
**Solution:** Settings Sync + Platform-specific keybindings
- Enable Settings Sync on both
- VS Code automatically adapts keyboard shortcuts per platform

### Scenario 3: Temporary/borrowed device
**Solution:** Codespaces
- No local installation needed
- Open browser → github.com/codespaces
- Full development environment in seconds
- Nothing persists on the temporary device

### Scenario 4: Team collaboration
**Solution:** Codespaces + Shared configuration
- Fork this repo or create your own with `.devcontainer`
- Everyone gets the same tools and extensions
- No "works on my machine" issues

## 🔧 Verify your setup

### Check Settings Sync status
1. Look for the sync icon (☁️) in the bottom-left of VS Code
2. Click it to see sync status
3. Green checkmark = successfully synced

### Check Codespace setup
Open a terminal in your codespace and run:
```bash
# Verify Azure CLI
az --version

# Verify Node.js
node --version

# Verify Python
python3 --version

# Verify .NET
dotnet --version

# Check installed extensions
code --list-extensions
```

## 📚 Next steps

1. **Customize your environment**
   - Add your favorite extensions to sync
   - Customize settings for your workflow
   - Set up platform-specific preferences

2. **Explore Azure development**
   - Install Azure CLI extensions
   - Connect to your Azure subscriptions
   - Deploy your first Azure Function

3. **Learn advanced features**
   - [Settings Sync Guide](docs/settings-sync-guide.md) - Deep dive into sync options
   - [Codespaces Guide](docs/codespaces-guide.md) - Master cloud development
   - [Contributing Guide](CONTRIBUTING.md) - Help improve this project

## ❓ Troubleshooting

### Settings Sync not working
- **Check internet connection** - Sync requires connectivity
- **Verify sign-in** - Click the sync icon to check status
- **Manual sync** - Click sync icon → "Sync Now"

### Codespace won't start
- **Check GitHub status** - Visit status.github.com
- **Try different browser** - Chrome, Edge, or Firefox work best
- **Use VS Code desktop** - Install GitHub Codespaces extension

### Extensions not installing
- **Wait a moment** - Large extensions take time
- **Check output** - View → Output → Select "Settings Sync"
- **Manual install** - Install problematic extensions individually

## 🆘 Get help

- **Documentation issues**: [Open an issue](https://github.com/YOUR_USERNAME/vscode-azure-dev-environment/issues)
- **Settings Sync help**: [VS Code Docs](https://code.visualstudio.com/docs/editor/settings-sync)
- **Codespaces help**: [GitHub Docs](https://docs.github.com/codespaces)
- **Azure help**: [Azure Docs](https://docs.microsoft.com/azure/)

## 🎉 You're all set!

Your development environment is now synchronized and ready to use across all your devices. Happy coding!

---

**Pro tip:** Bookmark this repository so you can quickly refer back to the guides and share with your team.
