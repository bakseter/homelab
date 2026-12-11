terraform {
  required_providers {
    authentik = {
      source  = "goauthentik/authentik"
      version = "2026.11.0"
    }

    cloudflare = {
      source  = "cloudflare/cloudflare"
      version = "5.30.0"
    }

    random = {
      source  = "hashicorp/random"
      version = "3.9.1"
    }

    tailscale = {
      source  = "tailscale/tailscale"
      version = "0.30.0"
    }
  }
}
