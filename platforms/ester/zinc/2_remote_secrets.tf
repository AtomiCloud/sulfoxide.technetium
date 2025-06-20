provider "infisical" {
  host          = "https://secrets.atomi.cloud"
  client_id     = var.infisical_client_id
  client_secret = var.infisical_client_secret
}

data "infisical_projects" "sulfoxide_technetium" {
  slug = "${local.platforms.sulfoxide.slug}-${local.platforms.sulfoxide.services.technetium.slug}"
}

data "infisical_secrets" "sulfoxide_technetium" {
  env_slug     = local.landscapes.arceus.slug
  workspace_id = data.infisical_projects.sulfoxide_technetium.id
  folder_path  = "/"
}

provider "neon" {
  api_key = data.infisical_secrets.sulfoxide_technetium.secrets["NEON_API_TOKEN"].value
}

provider "cloudflare" {
  api_token = data.infisical_secrets.sulfoxide_technetium.secrets["CLOUDFLARE_API_TOKEN"].value
}

provider "upstash" {
  api_key = data.infisical_secrets.sulfoxide_technetium.secrets["UPSTASH_API_KEY"].value
  email   = "kirinnee97@gmail.com"
}