# GitHub Codespaces Setup Guide

GitHub Codespaces provides a complete, cloud-based development environment that runs in your browser or in Visual Studio Code. This guide shows you how to use Codespaces for Azure development.

## What is GitHub Codespaces?

GitHub Codespaces is a cloud-hosted development environment that includes:

- ✅ Full Visual Studio Code editor (browser or desktop)
- ✅ Linux-based container with your tools pre-installed
- ✅ 2-core machine with 8 GB RAM (upgradable to 32-core, 64 GB)
- ✅ Up to 60 hours free per month for individual accounts
- ✅ Automatic synchronization with VS Code Settings Sync
- ✅ Persistent storage for your files and git repositories

## Why use Codespaces for Azure development?

**Benefits:**
- Work from any device with a browser
- No local setup required - start coding in seconds
- Consistent environment across all team members
- Automatic backups and version control
- Powered by Microsoft Azure infrastructure

**Ideal for:**
- Temporary devices or borrowed computers
- Quick prototyping and testing
- Working from tablets or low-powered devices
- Onboarding new team members
- Isolated development environments per project

## Prerequisites

- A GitHub account (free or paid)
- A repository on GitHub (public or private)
- Internet connection

## Step 1: Create your first Codespace

### Option A: From GitHub.com

1. Navigate to your repository on GitHub.com

2. Click the **Code** button (green button)

3. Select the **Codespaces** tab

4. Click **Create codespace on main** (or your default branch)

5. Wait 1-2 minutes while your codespace is created

6. Your browser opens with VS Code running in the cloud!

### Option B: From VS Code Desktop

1. Install the **GitHub Codespaces** extension in VS Code:
   - Press `Ctrl+Shift+X` (or `Cmd+Shift+X` on macOS)
   - Search for "GitHub Codespaces"
   - Click **Install**

2. Open the Command Palette (`Ctrl+Shift+P` or `Cmd+Shift+P`)

3. Type `Codespaces: Create New Codespace`

4. Select your repository and branch

5. Choose machine type (2-core recommended to start)

6. Your codespace opens in VS Code desktop

### Option C: From this repository

This repository includes a pre-configured `.devcontainer` setup optimized for Azure development:

1. Fork this repository to your GitHub account

2. On your forked repository, click **Code** → **Codespaces** → **Create codespace on main**

3. The codespace will automatically install:
   - Azure CLI
   - Node.js
   - Python
   - .NET SDK
   - Docker
   - Azure extensions for VS Code

## Step 2: Configure your Codespace

### Understanding the .devcontainer configuration

Your codespace behavior is defined by `.devcontainer/devcontainer.json`:

```json
{
  "name": "Azure Development Environment",
  "image": "mcr.microsoft.com/devcontainers/base:ubuntu",
  "features": {
    "ghcr.io/devcontainers/features/azure-cli:1": {},
    "ghcr.io/devcontainers/features/node:1": {},
    "ghcr.io/devcontainers/features/python:1": {}
  },
  "customizations": {
    "vscode": {
      "extensions": [
        "ms-vscode.azure-account",
        "ms-azuretools.vscode-azurefunctions"
      ]
    }
  }
}
```

### Customize for your needs

**To add extensions:**

Edit `.devcontainer/devcontainer.json` and add to the `extensions` array:

```json
"extensions": [
  "ms-vscode.azure-account",
  "ms-python.python",
  "your-extension-id"
]
```

**To add development tools:**

Add features to the `features` object:

```json
"features": {
  "ghcr.io/devcontainers/features/azure-cli:1": {},
  "ghcr.io/devcontainers/features/java:1": {
    "version": "17"
  }
}
```

**To run setup commands:**

Add a `postCreateCommand`:

```json
"postCreateCommand": "npm install && pip install -r requirements.txt"
```

## Step 3: Work in your Codespace

### Authenticate with Azure

1. Open the terminal in your codespace: `` Ctrl+` `` or `` Cmd+` ``

2. Run Azure login:
   ```bash
   az login --use-device-code
   ```

3. Follow the displayed instructions to authenticate

4. Verify authentication:
   ```bash
   az account show
   ```

### Install additional tools

Your codespace is a full Linux environment. Install anything you need:

```bash
# Install additional npm packages
npm install -g azure-functions-core-tools

# Install Python packages
pip install azure-cosmos azure-storage-blob

# Install system packages
sudo apt-get update
sudo apt-get install -y your-package
```

### Port forwarding

When you run a web server or application, Codespaces automatically forwards ports:

1. Start your application (e.g., `npm start` on port 3000)

2. VS Code detects the port and shows a notification

3. Click **Open in Browser** to access your app

4. To manually forward a port:
   - Open the **Ports** panel (View → Ports)
   - Click **Forward a Port**
   - Enter the port number

### Persisting data

**What persists:**
- ✅ Files in your workspace directory
- ✅ Git commits and branches
- ✅ VS Code settings synced via Settings Sync

**What doesn't persist:**
- ❌ System-wide packages (unless installed in postCreateCommand)
- ❌ Files outside the workspace directory
- ❌ Running processes (when codespace stops)

**Best practices:**
- Commit your work frequently
- Use `package.json`, `requirements.txt`, etc. for dependencies
- Document setup in `.devcontainer/postCreateCommand`

## Step 4: Manage your Codespaces

### Access existing codespaces

**From GitHub.com:**
1. Click your profile picture → **Your codespaces**
2. Click on a codespace to open it

**From VS Code:**
1. Command Palette → `Codespaces: Connect to Codespace`
2. Select from your list

### Stop a codespace

**Automatic:** Codespaces stop after 30 minutes of inactivity (configurable)

**Manual:**
1. In browser: Click the menu (☰) → **Stop Codespace**
2. In VS Code: Command Palette → `Codespaces: Stop Codespace`
3. From GitHub.com: Your codespaces page → **Stop codespace**

### Delete a codespace

1. Go to github.com/codespaces
2. Click the **...** menu next to the codespace
3. Select **Delete**

**Note:** Deleting a codespace deletes all uncommitted changes!

## Step 5: Optimize costs

### Free tier limits

GitHub provides free Codespaces usage:

- **Individual accounts:** 120 core-hours per month (60 hours on 2-core machine)
- **Storage:** 15 GB per month

### Cost optimization tips

1. **Use the right machine size:**
   - 2-core (4 GB RAM): Light development, documentation
   - 4-core (8 GB RAM): Most development tasks
   - 8-core (16 GB RAM): Heavy builds, large projects

2. **Stop codespaces when not in use:**
   - Set idle timeout: Settings → Codespaces → Idle Timeout
   - Manually stop when taking breaks

3. **Delete unused codespaces:**
   - Keep active projects only
   - Delete after merging feature branches

4. **Use prebuild configurations (paid plans):**
   - Speeds up codespace creation
   - Reduces total compute time

### Monitor usage

1. Go to github.com → Settings → Billing
2. Click **Codespaces** to see usage
3. Set spending limits to avoid surprises

## Advanced features

### Prebuilds

Speed up codespace creation by prebuildling containers:

1. Go to repository Settings → Codespaces
2. Click **Set up prebuild**
3. Configure triggers (e.g., on push to main)
4. New codespaces use the prebuild, starting in ~10 seconds

### Custom machine types

Need more power?

1. When creating a codespace, click **...** → **Change machine type**
2. Select from available options (up to 32-core, 64 GB RAM)
3. Note: Higher-powered machines consume free hours faster

### Secrets management

Store Azure credentials and API keys securely:

1. Go to github.com → Settings → Codespaces
2. Click **New secret**
3. Enter name and value
4. Select repositories that can access it
5. Access in your codespace as environment variable:
   ```bash
   echo $YOUR_SECRET_NAME
   ```

### Development container templates

Explore pre-built templates for common scenarios:

1. In repository, create `.devcontainer/devcontainer.json`
2. VS Code suggests templates when you open the folder
3. Or browse: https://containers.dev/templates

## Troubleshooting

### Codespace won't start

**Issue:** Codespace creation fails or times out.

**Solutions:**
1. Check `.devcontainer/devcontainer.json` for syntax errors
2. Review build logs: Click "View build log" during creation
3. Try a different base image
4. Remove problematic features temporarily

### Extensions not loading

**Issue:** VS Code extensions don't install or work.

**Solutions:**
1. Verify extension IDs in `devcontainer.json`
2. Some extensions don't support web version - use VS Code desktop
3. Check extension compatibility with Linux/codespaces
4. Rebuild codespace: Command Palette → `Codespaces: Rebuild Container`

### Port forwarding not working

**Issue:** Can't access forwarded ports.

**Solutions:**
1. Check port visibility: Ports panel → Right-click → Port Visibility → Public
2. Verify application is listening on `0.0.0.0`, not `localhost`
3. Check firewall settings in your application
4. Try manual port forwarding

### Performance is slow

**Issue:** Codespace feels sluggish.

**Solutions:**
1. Upgrade machine type
2. Close unused browser tabs
3. Use VS Code desktop instead of browser
4. Check if background processes are consuming resources
5. Consider using prebuild configurations

### Azure authentication fails

**Issue:** `az login` doesn't work.

**Solutions:**
1. Use device code flow: `az login --use-device-code`
2. Check your internet connection
3. Verify Azure CLI version: `az --version`
4. Try signing in through VS Code: Azure extension → Sign in

## Best practices for teams

### Standardize environments

1. Include `.devcontainer/devcontainer.json` in your repository
2. Document any manual setup steps in README
3. Use `postCreateCommand` for automated setup
4. Pin extension versions for consistency

### Repository secrets

For team projects, use repository-level secrets:

1. Repository Settings → Secrets and variables → Codespaces
2. Add secrets accessible to all team members
3. Use for shared API keys, connection strings

### Code review in Codespaces

1. Open a pull request on GitHub
2. Click **Code** → **Create codespace on [branch]**
3. Review and test changes in isolation
4. Delete codespace after review

## Comparison with local development

| Feature | Local VS Code | GitHub Codespaces |
|---------|--------------|-------------------|
| Setup time | Hours (install tools) | Minutes (ready to go) |
| Cost | Free | Free tier, then paid |
| Hardware | Your device | Cloud instances |
| Offline work | ✅ Yes | ❌ Internet required |
| Customization | Full control | Container-based |
| Team consistency | Manual sync | Automatic |

## Integration with Settings Sync

Codespaces automatically uses your VS Code Settings Sync:

1. When you open a codespace, it syncs settings from your account
2. Extensions are installed from your sync profile
3. Keybindings and preferences apply automatically
4. Changes in codespace sync back to your account

**Tip:** Enable Settings Sync (see [Settings Sync Guide](settings-sync-guide.md)) before using Codespaces for the best experience.

## Additional resources

### Official documentation
- [GitHub Codespaces Documentation](https://docs.github.com/codespaces)
- [Development Containers Specification](https://containers.dev/)
- [VS Code Remote Development](https://code.visualstudio.com/docs/remote/remote-overview)

### Azure resources
- [Azure for Students](https://azure.microsoft.com/free/students/)
- [Azure Free Account](https://azure.microsoft.com/free/)
- [Azure Documentation](https://docs.microsoft.com/azure/)

### Community
- [VS Code Discussions](https://github.com/microsoft/vscode/discussions)
- [GitHub Community](https://github.community/)
- [Dev Containers on GitHub](https://github.com/devcontainers)

## Next steps

Now that you're using Codespaces:

- Configure Settings Sync: [Settings Sync Guide](settings-sync-guide.md)
- Explore Azure development: [Azure Developer Guides](https://docs.microsoft.com/azure/developer/)
- Learn about dev containers: [containers.dev](https://containers.dev/)

---

**Questions or issues?** Open an issue on the [GitHub repository](https://github.com/YOUR_USERNAME/vscode-azure-dev-environment/issues).
