# Contributing to Azure Developer Environment Setup

Thank you for your interest in contributing to this project! This guide provides guidelines for contributing educational content and configurations.

## How to contribute

### Reporting issues

If you find a problem or have a suggestion:

1. Check if the issue already exists in [Issues](https://github.com/YOUR_USERNAME/vscode-azure-dev-environment/issues)
2. If not, create a new issue with:
   - Clear, descriptive title
   - Detailed description of the problem or suggestion
   - Steps to reproduce (for bugs)
   - Expected vs actual behavior
   - Screenshots if applicable

### Suggesting enhancements

We welcome ideas for improving the guides and configurations:

- New development tools or extensions
- Additional Azure services coverage
- Cross-platform compatibility improvements
- Better documentation or examples
- Performance or cost optimizations

### Contributing code or documentation

1. **Fork the repository**
   ```bash
   git clone https://github.com/YOUR_USERNAME/vscode-azure-dev-environment.git
   cd vscode-azure-dev-environment
   ```

2. **Create a feature branch**
   ```bash
   git checkout -b feature/your-feature-name
   ```

3. **Make your changes**
   - Follow the existing code style
   - Update documentation as needed
   - Test your changes thoroughly

4. **Commit your changes**
   ```bash
   git add .
   git commit -m "Add feature: description of your change"
   ```

5. **Push to your fork**
   ```bash
   git push origin feature/your-feature-name
   ```

6. **Create a pull request**
   - Go to the original repository on GitHub
   - Click "New Pull Request"
   - Select your fork and branch
   - Provide a clear description of your changes

## Guidelines

### Documentation style

Follow Microsoft's style guide principles:

- Use clear, concise language
- Write in second person ("you") for instructions
- Use active voice
- Include examples and code snippets
- Add screenshots for visual guidance
- Keep sections well-organized with clear headings

### Code style

For configuration files:

- Use consistent indentation (2 spaces for JSON)
- Add comments to explain non-obvious settings
- Test configurations before submitting
- Ensure cross-platform compatibility

### Testing changes

Before submitting:

1. Test `.devcontainer` changes by:
   - Creating a new codespace or rebuilding container
   - Verifying all extensions install correctly
   - Running the postCreateCommand successfully

2. Test documentation changes by:
   - Reading through for clarity and accuracy
   - Checking all links work
   - Verifying code examples are correct
   - Testing on different devices/platforms if possible

## Code of conduct

### Our standards

- Be respectful and inclusive
- Welcome newcomers and help them learn
- Focus on constructive feedback
- Assume good intentions
- Respect diverse viewpoints and experiences

### Unacceptable behavior

- Harassment, discrimination, or offensive comments
- Trolling or insulting remarks
- Publishing private information without permission
- Any conduct inappropriate in a professional setting

## Questions?

Feel free to:
- Open an issue for questions
- Start a discussion on GitHub Discussions
- Reach out to maintainers

## License

By contributing, you agree that your contributions will be licensed under the MIT License.

---

Thank you for helping make this resource better for the Azure developer community! 🚀
