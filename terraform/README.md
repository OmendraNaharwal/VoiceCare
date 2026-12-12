# Terraform for Render

This folder will manage the existing VoiceCare services on Render. The services
are currently live and deploy GHCR images, so import them into Terraform state
before managing or changing them. Do not run `terraform apply` until the
existing services have been imported and the planned changes have been reviewed.

## Prerequisites

- Terraform CLI 1.6 or newer
- A Render API key and Render owner ID

Set these in PowerShell for the current terminal only; never put the API key in
this repository:

```powershell
$env:RENDER_API_KEY = "your-render-api-key"
$env:RENDER_OWNER_ID = "usr-your-owner-id"
```

Initialize the provider from this folder:

```powershell
cd terraform
terraform init
```

The next step is to add Terraform resource definitions matching the live Render
services and import their `srv-...` IDs. Keep `terraform.tfstate` private; it can
contain service configuration and sensitive values. The repository `.gitignore`
already excludes Terraform state and provider cache files.
