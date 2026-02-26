# Settings Sync Setup Guide

Visual Studio Code Settings Sync allows you to synchronize your VS Code configuration across multiple devices. This guide walks you through the setup process.

## What gets synchronized

Settings Sync keeps the following in sync across all your devices:

- ✅ **Extensions**: All installed extensions and their versions
- ✅ **Settings**: User settings (settings.json)
- ✅ **Keyboard shortcuts**: Custom keybindings
- ✅ **User snippets**: Code snippets you've created
- ✅ **UI state**: Display language and activity bar visibility
- ✅ **Profiles**: Multiple configuration profiles (if using VS Code profiles)

## Prerequisites

- Visual Studio Code version 1.48 or later
- A Microsoft account or GitHub account
- Internet connection

## Step 1: Enable Settings Sync

### On your first device

1. Open Visual Studio Code

2. Open the Command Palette:
   - **Windows/Linux**: Press `Ctrl+Shift+P`
   - **macOS**: Press `Cmd+Shift+P`

3. Type `Settings Sync: Turn On` and select it

4. Choose what to sync:
   - ✅ Settings
   - ✅ Keyboard Shortcuts
   - ✅ Extensions
   - ✅ User Snippets
   - ✅ UI State
   - ✅ Profiles
   
   *Tip: You can keep all options enabled for a complete sync*

5. Select your sign-in method:
   - **Sign in with Microsoft** (recommended for Azure developers)
   - **Sign in with GitHub**

6. Authorize VS Code to access your account in the browser window that opens

7. Wait for the initial sync to complete. You'll see a success notification.

### On additional devices

1. Install Visual Studio Code (if not already installed)

2. Open Visual Studio Code

3. You may see a notification asking if you want to sync settings. Click **Yes**

4. Or manually enable it:
   - Open Command Palette (`Ctrl+Shift+P` or `Cmd+Shift+P`)
   - Type `Settings Sync: Turn On`
   - Select it

5. Sign in with the **same account** you used on your first device

6. Choose to **Merge** or **Replace** local settings:
   - **Merge**: Combines local and remote settings (recommended for first sync)
   - **Replace Local**: Completely replaces local settings with cloud settings

7. Wait for sync to complete. Your extensions will be automatically installed.

## Step 2: Verify sync status

### Check sync status

1. Look for the sync icon in the bottom-left corner of VS Code:
   - 🔄 Syncing in progress
   - ☁️ Sync complete
   - ⚠️ Sync error

2. Click the sync icon to see sync details and manually trigger a sync

### View sync settings

1. Open Settings: `File > Preferences > Settings` (or `Code > Preferences > Settings` on macOS)

2. Search for `Settings Sync`

3. Review options like:
   - `settingsSync.keybindingsPerPlatform`: Sync different keybindings per OS
   - `settingsSync.ignoredExtensions`: Exclude specific extensions from sync

## Step 3: Manage synced data

### Turn off sync temporarily

1. Open Command Palette (`Ctrl+Shift+P` or `Cmd+Shift+P`)
2. Type `Settings Sync: Turn Off`
3. Your local settings remain unchanged, but won't sync to the cloud

### Configure what to sync

1. Click the sync icon in the bottom-left corner
2. Click the gear icon next to "Settings Sync is On"
3. Select "Settings Sync: Configure..."
4. Toggle individual sync categories on/off

### Exclude specific settings or extensions

**To exclude settings:**

1. Open settings.json: `File > Preferences > Settings` → Click the file icon in the top-right
2. Add the `settingsSync.ignoredSettings` array:
   ```json
   {
     "settingsSync.ignoredSettings": [
       "terminal.integrated.fontSize",
       "workbench.colorTheme"
     ]
   }
   ```

**To exclude extensions:**

1. In settings.json, add:
   ```json
   {
     "settingsSync.ignoredExtensions": [
       "ms-vscode-remote.remote-wsl"
     ]
   }
   ```

## Best practices for Azure developers

### Recommended extensions to sync

For Azure development, ensure these extensions are synchronized:

- **Azure Account** (`ms-vscode.azure-account`)
- **Azure Resources** (`ms-azuretools.vscode-azureresourcegroups`)
- **Azure Functions** (`ms-azuretools.vscode-azurefunctions`)
- **Azure App Service** (`ms-azuretools.vscode-azureappservice`)
- **Azure Storage** (`ms-azuretools.vscode-azurestorage`)
- **Azure Databases** (`ms-azuretools.vscode-cosmosdb`)
- **Docker** (`ms-azuretools.vscode-docker`)
- **Bicep** (`ms-azuretools.vscode-bicep`)

### Platform-specific settings

If you work across Windows and macOS, enable platform-specific keybindings:

```json
{
  "settingsSync.keybindingsPerPlatform": true
}
```

This ensures `Ctrl` shortcuts on Windows/Linux and `Cmd` shortcuts on macOS work correctly.

### Settings to consider excluding

Some settings are machine-specific and shouldn't sync:

```json
{
  "settingsSync.ignoredSettings": [
    "window.zoomLevel",
    "terminal.integrated.shell.windows",
    "terminal.integrated.shell.linux",
    "http.proxy"
  ]
}
```

## Troubleshooting

### Extensions not installing

**Issue**: Extensions don't install automatically on a new device.

**Solution**:
1. Check your internet connection
2. Manually trigger sync: Click the sync icon → "Sync Now"
3. Check the Output panel: `View > Output` → Select "Settings Sync" from dropdown
4. Reinstall problematic extensions manually

### Sync conflicts

**Issue**: Different settings on different machines cause conflicts.

**Solution**:
1. Choose one device as the "source of truth"
2. On that device: `Settings Sync: Show Synced Data`
3. On other devices: Turn off sync, then turn it back on and choose "Replace Local"

### Sign-in issues

**Issue**: Can't sign in or authentication fails.

**Solution**:
1. Open Command Palette → `Settings Sync: Show Log`
2. Check for authentication errors
3. Sign out: `Settings Sync: Turn Off`
4. Clear authentication: Delete stored credentials in your system keychain
5. Sign in again: `Settings Sync: Turn On`

### "Sync is too frequent" warning

**Issue**: VS Code warns that sync is happening too often.

**Solution**:
1. Don't manually sync repeatedly
2. Let automatic sync handle updates
3. If you have many devices, ensure they're not all syncing simultaneously

## Advanced configuration

### Use different profiles for different projects

VS Code profiles let you have different settings for different types of work:

1. Create a profile: `File > Preferences > Profiles > Create Profile`
2. Name it (e.g., "Azure Development", "Python Projects")
3. Configure settings and extensions for that profile
4. Settings Sync will sync all your profiles

### Sync across organizational boundaries

If you work for multiple organizations:

1. Use different Microsoft/GitHub accounts for each organization
2. Create separate VS Code profiles
3. Link each profile to a different account

## Additional resources

- [Official VS Code Settings Sync documentation](https://code.visualstudio.com/docs/editor/settings-sync)
- [VS Code Settings Reference](https://code.visualstudio.com/docs/getstarted/settings)
- [VS Code Profiles Documentation](https://code.visualstudio.com/docs/editor/profiles)

## Next steps

Now that Settings Sync is configured, explore cloud-based development:

- [GitHub Codespaces Setup Guide](codespaces-guide.md)
- [Azure Remote Development](https://docs.microsoft.com/azure/developer/)

---

**Questions or issues?** Open an issue on the [GitHub repository](https://github.com/YOUR_USERNAME/vscode-azure-dev-environment/issues).
