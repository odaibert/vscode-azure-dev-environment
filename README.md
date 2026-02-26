# Azure Developer Environment Setup

A comprehensive guide for Microsoft Azure developers to synchronize Visual Studio Code configurations across multiple devices using GitHub and cloud-based development environments.

## Overview

This repository provides step-by-step guides and ready-to-use configurations for:

- **Settings Sync**: Keep your VS Code extensions, settings, and preferences synchronized across all your devices
- **GitHub Codespaces**: Access a full development environment from anywhere with just a browser

Whether you're working from multiple laptops, switching between Windows and macOS, or collaborating with a team, these tools ensure a consistent development experience.

## What you'll learn

✅ How to enable and configure VS Code Settings Sync  
✅ How to set up GitHub Codespaces for your projects  
✅ Best practices for multi-device Azure development  
✅ How to maintain consistent tooling across platforms  

## Prerequisites

- Visual Studio Code installed on your device(s)
- A GitHub or Microsoft account
- Basic familiarity with VS Code

## Getting started

### Option 1: Settings Sync (Free)

Perfect for synchronizing your local VS Code installations across multiple devices.

**Read the guide:** [Settings Sync Setup Guide](docs/settings-sync-guide.md)

**Key features:**
- Syncs extensions, settings, keybindings, and snippets
- Works across Windows, macOS, and Linux
- Free and built into VS Code
- Uses your Microsoft or GitHub account

### Option 2: GitHub Codespaces (Cloud-based)

Ideal for working from anywhere without installing anything locally.

**Read the guide:** [GitHub Codespaces Setup Guide](docs/codespaces-guide.md)

**Key features:**
- Full VS Code environment in the browser or desktop
- Pre-configured development containers
- 60 hours free per month for individual accounts
- Powered by Azure infrastructure

## Quick start with this repository

1. Clone this repository:
   ```bash
   git clone https://github.com/YOUR_USERNAME/vscode-azure-dev-environment.git
   cd vscode-azure-dev-environment
   ```

2. Open in GitHub Codespaces:
   - Click the **Code** button on GitHub
   - Select **Codespaces** tab
   - Click **Create codespace on main**

3. Or open locally and enable Settings Sync:
   - Open VS Code
   - Press `F1` and type "Settings Sync: Turn On"
   - Sign in with your Microsoft or GitHub account

## Repository structure

```
vscode-azure-dev-environment/
├── .devcontainer/
│   └── devcontainer.json          # Codespaces configuration
├── docs/
│   ├── settings-sync-guide.md     # Step-by-step Settings Sync guide
│   └── codespaces-guide.md        # Step-by-step Codespaces guide
├── .gitignore
├── LICENSE
└── README.md
```

## Use cases

This setup is ideal for:

- **Multi-device developers**: Working from home, office, and personal laptops
- **Cross-platform teams**: Switching between Windows and macOS
- **Remote workers**: Accessing development environments from anywhere
- **Azure developers**: Building cloud-native applications with consistent tooling

## Additional resources

### Microsoft documentation
- [Visual Studio Code Settings Sync](https://code.visualstudio.com/docs/editor/settings-sync)
- [Azure Developer Documentation](https://docs.microsoft.com/azure/developer/)
- [VS Code Remote Development](https://code.visualstudio.com/docs/remote/remote-overview)

### GitHub documentation
- [GitHub Codespaces Documentation](https://docs.github.com/codespaces)
- [Development Containers](https://containers.dev/)
- [Codespaces Quickstart](https://docs.github.com/codespaces/getting-started/quickstart)

## Contributing

Contributions are welcome! If you have suggestions for improving these guides or adding new configurations:

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/improvement`)
3. Commit your changes (`git commit -m 'Add new feature'`)
4. Push to the branch (`git push origin feature/improvement`)
5. Open a Pull Request

## Support

If you encounter issues or have questions:

- Open an [issue](https://github.com/YOUR_USERNAME/vscode-azure-dev-environment/issues) on GitHub
- Check the [Microsoft documentation](https://docs.microsoft.com)
- Visit the [VS Code community](https://github.com/microsoft/vscode/discussions)

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## Acknowledgments

Built for the Microsoft Azure developer community with ❤️

---

**Made with** [Visual Studio Code](https://code.visualstudio.com/) | **Powered by** [GitHub Codespaces](https://github.com/features/codespaces) | **Deployed on** [Microsoft Azure](https://azure.microsoft.com/)
