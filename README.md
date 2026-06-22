# Requirements
| Requirement | Notes |
|---|---|
| Azure subscription | With permission to create resource groups (Contributor or Owner at subscription or RG scope). |
| Python 3.10+ | Verify with `python --version`. |
| Azure CLI | For `az login` and Front Door commands. Verify with `az version`. |
| Azure Functions Core Tools v4 | For running/deploying the serverless API locally. |
| VS Code + Azure Functions extension | Editing and debugging. |



## Instructions
create your virtual environment
```bash
python -m venv .venv
```

Install dependencies
```bash
pip install -r requirements.txt
```

Sign in once at the start so the SDK and CLI share credentials:

```bash
az login
az account set --subscription "<YOUR_SUBSCRIPTION_ID>"
```

Create environment variables, these will be used later
```bash
export AZURE_SUBSCRIPTION_ID="<YOUR_SUBSCRIPTION_ID>"
export STORAGE_ACCOUNT_NAME="cst8921lab6<your_initials><digits>"
export AZURE_RG="cst8921-lab6-rg"
export AZURE_LOCATION="canadacentral"
```

Run the Provision.py file with
```bash
python provision.py
```

Create a role assignment
```bash
az role assignment create \
  --assignee "$(az ad signed-in-user show --query id -o tsv | tr -d '\r\n')" \
  --role "Storage Blob Data Owner" \
  --scope "/subscriptions/$AZURE_SUBSCRIPTION_ID/resourceGroups/$AZURE_RG/providers/Microsoft.Storage/storageAccounts/$STORAGE_ACCOUNT_NAME"
```

Run enable_static_website.py
```bash
python enable_static_website.py
```

navigate to api folder
```bash
cd api
```

Press F1 and select "Create Fuction App In Azure (Advanced) and follow the configuration instructions.  
Once the Function App is created, press F1 again and this time select "Deploy to Function App" and select the function app you created.

Run
```bash
az functionapp show -g AZURE_RG -n <your-function-app-name> --query "defaultHostName" -o tsv
```
to get the url for your function app.

open the site/config1.js file and replace the "your-site-here" with the output of the command above.

Run deploy.py
```bash
python deploy.py
```

navigate to the url provided in the output of deploy.py and your static page should be vistible with a counter keeping track of page vists.

Run
```bash
python cleanup.py
```
to cleanup and remove/delete all created resources.