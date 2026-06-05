terraform {
  required_providers {
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "~> 2.0"
    }
  }
}

provider "kubernetes" {
  # Uses in-cluster service account credentials automatically
}

resource "kubernetes_config_map" "example" {
  metadata {
    name      = "tf-demo-configmap"
    namespace = var.namespace
  }

  data = {
    environment = "demo"
    managed_by  = "terraform"
  }
}
