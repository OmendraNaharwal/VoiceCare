# Import the already-running services into Terraform state.
# `terraform plan -generate-config-out=generated.tf` will draft their resource
# configuration. Review it before any apply.
import {
  to = render_web_service.backend
  id = "srv-dcee8sff3r2c73cee9l0"
}

import {
  to = render_web_service.frontend
  id = "srv-dcef9pnf3r2c73chnuc0"
}
