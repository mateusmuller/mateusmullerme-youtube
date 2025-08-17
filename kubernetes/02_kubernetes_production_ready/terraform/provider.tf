terraform {
  required_providers {
    proxmox = {
      source  = "telmate/proxmox"
      version = "3.0.1"
    }
  }
}


provider "proxmox" {
  pm_api_url      = "https://proxmox.foxfire.local:8006/api2/json"
  pm_tls_insecure = true
}

