terraform {
    required_providers {
      cloudflare = {
        source = "cloudflare/cloudflare"
        version = "~> 5"
      }
    }
}

provider "cloudflare" {

}

resource "cloudflare_d1_database" "produtos" {
    account_id = var.cloudflare_account_id
    name = "produtos-db"

    read_replication = {
      mode = "disabled"
    }
}