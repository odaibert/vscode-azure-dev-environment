# Example: Azure Function Project Setup

This example demonstrates how to use this repository's configuration with a real Azure Functions project.

## Project structure

```
my-azure-function/
├── .devcontainer/
│   └── devcontainer.json          # From this repo
├── .vscode/
│   ├── settings.json
│   ├── launch.json
│   └── tasks.json
├── src/
│   └── functions/
│       ├── HttpTrigger/
│       │   ├── __init__.py
│       │   └── function.json
│       └── TimerTrigger/
│           ├── __init__.py
│           └── function.json
├── tests/
│   └── test_functions.py
├── .gitignore
├── host.json
├── requirements.txt
└── README.md
```

## Setup instructions

### 1. Create your project

```bash
# Create project directory
mkdir my-azure-function
cd my-azure-function

# Initialize git
git init

# Copy .devcontainer from this repo
cp -r /path/to/vscode-azure-dev-environment/.devcontainer .

# Initialize Azure Functions project
func init --python
```

### 2. Create a function

```bash
# Create HTTP trigger function
func new --name HttpTrigger --template "HTTP trigger" --authlevel "anonymous"

# Create Timer trigger function
func new --name TimerTrigger --template "Timer trigger"
```

### 3. Add dependencies

Create `requirements.txt`:
```txt
azure-functions
azure-identity
azure-storage-blob
azure-cosmos
requests
```

### 4. Configure VS Code settings

Create `.vscode/settings.json`:
```json
{
  "python.defaultInterpreterPath": "${workspaceFolder}/.venv/bin/python",
  "python.linting.enabled": true,
  "python.linting.pylintEnabled": true,
  "python.formatting.provider": "black",
  "editor.formatOnSave": true,
  "files.exclude": {
    "**/__pycache__": true,
    "**/*.pyc": true
  },
  "azureFunctions.deploySubpath": ".",
  "azureFunctions.projectLanguage": "Python",
  "azureFunctions.projectRuntime": "~4"
}
```

### 5. Add launch configuration

Create `.vscode/launch.json`:
```json
{
  "version": "0.2.0",
  "configurations": [
    {
      "name": "Attach to Python Functions",
      "type": "python",
      "request": "attach",
      "port": 9091,
      "preLaunchTask": "func: host start"
    }
  ]
}
```

### 6. Open in Codespaces

```bash
# Push to GitHub
git add .
git commit -m "Initial commit"
git remote add origin https://github.com/YOUR_USERNAME/my-azure-function.git
git push -u origin main

# Then on GitHub:
# Code → Codespaces → Create codespace on main
```

### 7. Run locally in Codespace

```bash
# Create virtual environment
python -m venv .venv
source .venv/bin/activate

# Install dependencies
pip install -r requirements.txt

# Start Functions runtime
func start
```

## Example function code

### HTTP Trigger (`src/functions/HttpTrigger/__init__.py`)

```python
import logging
import json
import azure.functions as func

def main(req: func.HttpRequest) -> func.HttpResponse:
    logging.info('Python HTTP trigger function processed a request.')

    name = req.params.get('name')
    if not name:
        try:
            req_body = req.get_json()
        except ValueError:
            pass
        else:
            name = req_body.get('name')

    if name:
        return func.HttpResponse(
            json.dumps({"message": f"Hello, {name}!"}),
            mimetype="application/json",
            status_code=200
        )
    else:
        return func.HttpResponse(
            json.dumps({"error": "Please pass a name parameter"}),
            mimetype="application/json",
            status_code=400
        )
```

### Timer Trigger (`src/functions/TimerTrigger/__init__.py`)

```python
import datetime
import logging
import azure.functions as func

def main(mytimer: func.TimerRequest) -> None:
    utc_timestamp = datetime.datetime.utcnow().replace(
        tzinfo=datetime.timezone.utc).isoformat()

    if mytimer.past_due:
        logging.info('The timer is past due!')

    logging.info('Python timer trigger function ran at %s', utc_timestamp)
```

## Testing

Create `tests/test_functions.py`:

```python
import unittest
from unittest.mock import Mock, patch
import azure.functions as func
import sys
sys.path.insert(0, '../src/functions')

from HttpTrigger import main as http_main

class TestHttpTrigger(unittest.TestCase):
    def test_http_trigger_with_name(self):
        # Arrange
        req = func.HttpRequest(
            method='GET',
            body=None,
            url='/api/HttpTrigger',
            params={'name': 'Azure'}
        )

        # Act
        response = http_main(req)

        # Assert
        self.assertEqual(response.status_code, 200)
        self.assertIn('Hello, Azure!', response.get_body().decode())

    def test_http_trigger_without_name(self):
        # Arrange
        req = func.HttpRequest(
            method='GET',
            body=None,
            url='/api/HttpTrigger',
            params={}
        )

        # Act
        response = http_main(req)

        # Assert
        self.assertEqual(response.status_code, 400)

if __name__ == '__main__':
    unittest.main()
```

Run tests:
```bash
python -m pytest tests/
```

## Deploy to Azure

### Using Azure CLI

```bash
# Login to Azure
az login

# Create resource group
az group create --name MyResourceGroup --location eastus

# Create storage account
az storage account create \
    --name mystorageaccount \
    --resource-group MyResourceGroup \
    --location eastus \
    --sku Standard_LRS

# Create function app
az functionapp create \
    --resource-group MyResourceGroup \
    --consumption-plan-location eastus \
    --runtime python \
    --runtime-version 3.9 \
    --functions-version 4 \
    --name my-function-app \
    --storage-account mystorageaccount \
    --os-type Linux

# Deploy
func azure functionapp publish my-function-app
```

### Using VS Code

1. Open Azure extension (Shift+Alt+A)
2. Sign in to Azure
3. Click "Deploy to Function App"
4. Select subscription and function app
5. Confirm deployment

## CI/CD with GitHub Actions

Create `.github/workflows/deploy.yml`:

```yaml
name: Deploy Azure Function

on:
  push:
    branches:
      - main

jobs:
  build-and-deploy:
    runs-on: ubuntu-latest
    steps:
      - name: Checkout code
        uses: actions/checkout@v3

      - name: Setup Python
        uses: actions/setup-python@v4
        with:
          python-version: '3.9'

      - name: Install dependencies
        run: |
          python -m pip install --upgrade pip
          pip install -r requirements.txt

      - name: Run tests
        run: |
          pip install pytest
          pytest tests/

      - name: Deploy to Azure Functions
        uses: Azure/functions-action@v1
        with:
          app-name: my-function-app
          package: .
          publish-profile: ${{ secrets.AZURE_FUNCTIONAPP_PUBLISH_PROFILE }}
```

## Benefits of using this setup

✅ **Consistent environment**: Everyone on your team has the same tools  
✅ **Fast onboarding**: New team members start coding in minutes  
✅ **Works anywhere**: Develop from any device with Codespaces  
✅ **Pre-configured**: All Azure extensions and tools ready to use  
✅ **Synced settings**: Your preferences follow you across devices  

## Additional resources

- [Azure Functions Python Developer Guide](https://docs.microsoft.com/azure/azure-functions/functions-reference-python)
- [Azure Functions triggers and bindings](https://docs.microsoft.com/azure/azure-functions/functions-triggers-bindings)
- [Testing Azure Functions](https://docs.microsoft.com/azure/azure-functions/functions-test-a-function)

---

Need help? Check out the [main documentation](../README.md) or [open an issue](https://github.com/YOUR_USERNAME/vscode-azure-dev-environment/issues).
