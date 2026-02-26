# Frequently Asked Questions

Common questions about VS Code Settings Sync and GitHub Codespaces for Azure development.

## General Questions

### What's the difference between Settings Sync and Codespaces?

**Settings Sync:**
- Syncs your VS Code configuration across devices
- Works with local VS Code installations
- Free and built into VS Code
- Syncs: extensions, settings, keybindings, snippets

**Codespaces:**
- Complete cloud-based development environment
- Runs in browser or VS Code desktop
- Includes Settings Sync automatically
- Provides: compute, storage, pre-installed tools
- 60 hours free per month, then paid

**Think of it this way:** Settings Sync is like Dropbox for your VS Code configuration. Codespaces is like having a complete computer in the cloud.

### Can I use both together?

Yes! They work great together:
1. Enable Settings Sync to keep your preferences synced
2. When you open a Codespace, it automatically uses your synced settings
3. Any changes you make in Codespaces sync back to your local VS Code

### Which should I choose?

**Use Settings Sync if:**
- You have your own laptops/computers
- You want to work offline
- You don't need cloud compute power
- You want the simplest free solution

**Use Codespaces if:**
- You need to work from any device
- You want pre-configured environments
- You're collaborating with a team
- You need more powerful hardware than your local machine

**Use both if:**
- You want maximum flexibility
- You work both locally and in the cloud
- You want consistent settings everywhere

## Settings Sync Questions

### Does Settings Sync work offline?

Yes and no:
- Once synced, your settings work offline on each device
- Sync itself requires internet connectivity
- Changes made offline will sync when you reconnect

### How often does Settings Sync sync?

Automatically in the background every few minutes when:
- You install/uninstall an extension
- You change a setting
- You modify keybindings or snippets

You can also manually sync anytime by clicking the sync icon.

### Can I sync between personal and work accounts?

Not directly with the same sync account. Options:
1. Use VS Code Profiles with different sync accounts per profile
2. Manually export/import settings
3. Use separate VS Code installations

### What if I don't want to sync everything?

You can exclude specific items:

```json
{
  "settingsSync.ignoredSettings": [
    "your.setting.name"
  ],
  "settingsSync.ignoredExtensions": [
    "extension-id"
  ]
}
```

### Do my Azure credentials sync?

No. For security reasons:
- Credentials and secrets never sync
- Sign-in tokens are device-specific
- You need to sign in to Azure on each device

### Can I see what's being synced?

Yes! Command Palette → `Settings Sync: Show Synced Data`

### How do I reset/clear synced data?

1. Command Palette → `Settings Sync: Turn Off`
2. Go to your Microsoft/GitHub account settings
3. Revoke VS Code authorization
4. Turn sync back on to start fresh

## Codespaces Questions

### How much does Codespaces cost?

**Free tier (personal account):**
- 120 core-hours per month
- 15 GB storage
- Example: 60 hours on a 2-core machine

**After free tier:**
- 2-core: $0.18/hour
- 4-core: $0.36/hour
- 8-core: $0.72/hour
- Storage: $0.07/GB per month

**Enterprise:** Volume pricing available

### How do I avoid unexpected charges?

1. Set idle timeout (Settings → Codespaces → Idle Timeout)
2. Stop codespaces when not in use
3. Delete unused codespaces
4. Set spending limits on GitHub
5. Use 2-core machines for most work

### Does my code stay private?

Yes:
- Code stays in your GitHub repository
- Codespaces run in isolated containers
- Only you can access your codespaces
- Private repos stay private

### Can I use Codespaces without GitHub?

No, Codespaces requires:
- A GitHub account
- A GitHub repository
- The code stored on GitHub

Alternatives:
- Microsoft Dev Box (Azure-based, no GitHub required)
- Azure VM with Remote-SSH
- VS Code Remote Containers (local Docker)

### What happens if I lose internet connection?

- Browser-based Codespaces stop working
- VS Code desktop can continue for a short time (cached)
- Your work is saved on the remote codespace
- Reconnects automatically when internet returns

**For offline work:** Use local VS Code with Settings Sync

### Can I use Codespaces on a tablet or Chromebook?

Yes! Browser-based Codespaces work on:
- iPad/tablets with keyboard
- Chromebooks
- Low-powered devices
- Any modern browser

Limitations:
- Some keyboard shortcuts may not work
- Extensions requiring native code may not work
- Performance depends on internet speed

### How powerful is a Codespace?

Default (2-core):
- 2 CPU cores
- 8 GB RAM
- 32 GB storage
- SSD storage

Can upgrade to:
- 4-core (16 GB RAM)
- 8-core (32 GB RAM)
- 16-core (64 GB RAM)
- 32-core (128 GB RAM)

### Do Codespaces timeout?

Yes, they auto-stop after:
- **Default:** 30 minutes of inactivity
- **Configurable:** 5 minutes to 4 hours
- **Stopped codespaces** don't consume compute hours (only storage)

### Can I SSH into a Codespace?

Yes:
```bash
gh codespace ssh
```

Or use VS Code Remote-SSH extension.

## Azure Development Questions

### Do I need an Azure subscription?

For learning and development:
- **No** - You can use Azure CLI, develop code, use emulators
- **Yes** - To deploy to actual Azure resources

**Free options:**
- [Azure Free Account](https://azure.microsoft.com/free/) - $200 credit
- [Azure for Students](https://azure.microsoft.com/free/students/) - $100 credit

### Are Azure tools pre-installed in Codespaces?

With this repository's configuration, yes:
- Azure CLI
- Azure Functions Core Tools
- Azure VS Code extensions
- Azure SDKs for Python, Node.js, .NET

### Can I connect to my Azure resources from Codespaces?

Yes:
1. `az login --use-device-code` in the terminal
2. Or sign in through VS Code Azure extension
3. Access your subscriptions, resources, etc.

### Is it secure to use Azure credentials in Codespaces?

Yes, if you follow best practices:
- ✅ Use `az login` (token-based, expires)
- ✅ Use GitHub Secrets for CI/CD
- ✅ Use managed identities when possible
- ❌ Don't hardcode credentials
- ❌ Don't commit secrets to git

### Can multiple people share a Codespace?

Not directly. Each codespace belongs to one user.

For collaboration:
- Use Live Share extension in Codespaces
- Each person creates their own codespace from the same repo
- Use pull requests for code review

## Technical Questions

### What operating system do Codespaces use?

Linux (Ubuntu) by default. You can customize:
- Use different base images
- Install additional packages
- Configure via `.devcontainer/devcontainer.json`

### Can I use Docker in Codespaces?

Yes! This repository's configuration includes Docker:
- Docker CLI is available
- Docker-in-Docker is configured
- Run containers inside your codespace

### Can I access localhost from outside?

Yes, through port forwarding:
- Codespaces auto-forwards detected ports
- Access via browser through GitHub's proxy
- Can make ports public or private

### Do Codespaces support GPU workloads?

Not currently. For GPU work, use:
- Local development
- Azure ML Compute
- Azure VM with GPU
- GitHub Actions with GPU runners

### Can I customize the container image?

Yes! Edit `.devcontainer/devcontainer.json`:

```json
{
  "image": "mcr.microsoft.com/devcontainers/python:3.11",
  "features": {
    "ghcr.io/devcontainers/features/node:1": {}
  },
  "postCreateCommand": "pip install -r requirements.txt"
}
```

## Troubleshooting

### My extensions keep disappearing

**Settings Sync:**
- Ensure you're signed in (check sync icon)
- Check internet connection
- Verify extension isn't in `ignoredExtensions`
- Try manual sync

**Codespaces:**
- Add to `.devcontainer/devcontainer.json`
- Rebuild container
- Some extensions don't support web/remote

### Sync is showing conflicts

1. Choose which device has the correct settings
2. On other devices: Turn off sync
3. Turn sync back on and choose "Replace Local"

### Codespace creation is failing

1. Check `.devcontainer/devcontainer.json` syntax
2. Review build logs for errors
3. Try simpler base image
4. Remove problematic features
5. Check GitHub Status page

### I hit my Codespaces limit

Options:
1. Wait for monthly reset
2. Upgrade to paid plan
3. Delete unused codespaces
4. Use local development with Settings Sync
5. Optimize usage (lower machine type, stop when idle)

## Getting Help

### Where can I get more help?

**Settings Sync:**
- [Official Documentation](https://code.visualstudio.com/docs/editor/settings-sync)
- [VS Code GitHub Issues](https://github.com/microsoft/vscode/issues)

**Codespaces:**
- [GitHub Docs](https://docs.github.com/codespaces)
- [GitHub Community](https://github.community/)
- [GitHub Support](https://support.github.com/)

**Azure:**
- [Azure Documentation](https://docs.microsoft.com/azure/)
- [Microsoft Learn](https://docs.microsoft.com/learn/)
- [Stack Overflow](https://stackoverflow.com/questions/tagged/azure)

**This Project:**
- [Open an Issue](https://github.com/YOUR_USERNAME/vscode-azure-dev-environment/issues)
- [Discussion Forum](https://github.com/YOUR_USERNAME/vscode-azure-dev-environment/discussions)

---

**Didn't find your answer?** [Ask a question on GitHub](https://github.com/YOUR_USERNAME/vscode-azure-dev-environment/issues/new/choose)
