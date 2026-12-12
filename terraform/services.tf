resource "render_web_service" "backend" {
  name              = "VoiceCare"
  plan              = "free"
  region            = "virginia"
  environment_id    = "evm-dcee7juk1f9s73a0jcu0"
  health_check_path = ""
  root_directory    = ""

  maintenance_mode = {
    enabled = false
    uri     = ""
  }

  notification_override = {
    notifications_to_send         = "default"
    preview_notifications_enabled = "default"
  }

  previews = {
    generation = "off"
  }

  runtime_source = {
    image = {
      image_url = "ghcr.io/omendranaharwal/voicecare-backend"
      tag       = "latest"
    }
  }

  lifecycle {
    # Keep Render environment variables out of Terraform configuration.
    ignore_changes = [env_vars, secret_files]
  }
}

resource "render_web_service" "frontend" {
  name              = "voicecare-frontend:latest"
  plan              = "free"
  region            = "virginia"
  environment_id    = "evm-dcee7juk1f9s73a0jcu0"
  health_check_path = ""
  root_directory    = ""

  maintenance_mode = {
    enabled = false
    uri     = ""
  }

  notification_override = {
    notifications_to_send         = "default"
    preview_notifications_enabled = "default"
  }

  previews = {
    generation = "off"
  }

  runtime_source = {
    image = {
      image_url = "ghcr.io/omendranaharwal/voicecare-frontend"
      tag       = "latest"
    }
  }

  lifecycle {
    # Keep Render environment variables out of Terraform configuration.
    ignore_changes = [env_vars, secret_files]
  }
}
