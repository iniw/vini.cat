terraform {
  required_providers {
    cloudflare = {
      source  = "cloudflare/cloudflare"
      version = "~> 5.30"
    }
  }
}

provider "cloudflare" {}

provider "cloudflare" {
  alias     = "workers"
  api_token = var.workers_api_token
}
