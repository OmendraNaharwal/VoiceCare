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

`services.tf` defines the existing backend and frontend GHCR services, and
`imports.tf` records their Render IDs. The environment variables remain managed
in Render and are ignored by Terraform. Keep `terraform.tfstate` private; it can
contain sensitive values. The repository `.gitignore` excludes state, the
generated configuration, and provider cache files.

GitHub Actions checks Terraform formatting and validates the configuration. It
does not run `plan`: the current Terraform state is local and is not available
to GitHub Actions. Configure a remote state backend before adding automated
plans or applies.
