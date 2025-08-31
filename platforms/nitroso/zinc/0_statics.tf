locals {

  regions = {
    neon          = "aws-ap-southeast-1"
    upstash       = "ap-southeast-1"
    digital_ocean = "sgp1"
    cloudflare    = "APAC"
    aws           = "ap-southeast-1"
  }

  neon_org_id      = "org-polished-math-85198882"
  infisical_org_id = "d45d5d15-cdde-4a47-ba22-fbd34657732e"

  cloudflare = {
    account_id        = "177aa484a66427793543c5e958f8d020"
    warp_policy_id    = "55971cbe-2ddf-4c30-b504-abbb901a0600"
    gateway_policy_id = "274146bb-6ccf-4988-bc61-79a070acbb1a"
    zone              = "atomi.cloud"
  }

  clusters = {
    digital_ocean = {
      set   = "opal-ruby"
      blue  = "opal"
      green = "ruby"
    }
    linode = {
      set   = "onyx-jade"
      blue  = "onyx"
      green = "jade"
    }
    vultr = {
      set   = "mica-talc"
      blue  = "mica"
      green = "talc"
    }
    aws = {
      set   = "topaz-amber"
      blue  = "topaz"
      green = "amber"
    }
    gcp = {
      set   = "agate-lapis"
      blue  = "agate"
      green = "lapis"
    }
    azure = {
      set   = "beryl-coral"
      blue  = "beryl"
      green = "coral"
    }
  }

  platforms = {

    ester = {
      name = "Ester"
      slug = "ester"

      services = {
        argon = {
          name        = "KKMO Landing Page"
          slug        = "argon"
          description = "Landing page for KKMO"
        }

        helium = {
          name        = "KKMO Web App"
          slug        = "helium"
          description = "KKMO Web Application, the web equivalent of the KKMO Mobile"
        }

        neon = {
          name        = "KKMO Mobile App"
          slug        = "neon"
          description = "KKMO Mobile Application, the mobile equivalent of the KKMO Web"
        }

        zinc = {
          name        = "KKMO API"
          slug        = "zinc"
          description = "REST API for KKMO"
        }
      }
    }

    alcohol = {
      name = "Alcohol"
      slug = "alcohol"

      services = {
        zinc = {
          name        = "API"
          slug        = "zinc"
          description = "API for LazyTax.club"
        }

        argon = {
          name        = "WebApp"
          slug        = "argon"
          description = "WebApp for LazyTax.club"
        }
      }

    }

    nitroso = {
      name = "Nitroso"
      slug = "nitroso"

      services = {
        tin = {
          name        = "Synchronizers"
          slug        = "tin"
          description = "System of pollers and synchronizers for BunnyBooker"
        }
        argon = {
          name        = "Frontend"
          slug        = "argon"
          description = "Frontend for BunnyBooker"
        }
        helium = {
          name        = "Pollee"
          slug        = "helium"
          description = "Pollee for BunnyBooker"
        }
        zinc = {
          name        = "API"
          slug        = "zinc"
          description = "API for BunnyBooker"
        }
      }
    }

    sulfoxide = {
      name = "Sulfoxide"
      slug = "sulfoxide"

      services = {
        sos = {
          name        = "Secret of secrets"
          slug        = "sos"
          description = "Secrets of other infisical secrets"
        }
        tofu = {
          name        = "Tofu"
          slug        = "tofu"
          description = "IaC for AtomiCloud"
        }
        technetium = {
          name        = "Technetium"
          slug        = "technetium"
          description = "IaC for L2 Components for AtomiCloud"
        }

        argocd = {
          name        = "ArgoCD"
          slug        = "helium"
          description = "Deployment platform using GitOps"
        }
        backup_engine = {
          name        = "Backup Engine"
          slug        = "fluorine"
          description = "Velero as the backup engine for Kubernetes"
        }
        secrets_engine = {
          name        = "Secrets Engine"
          slug        = "cobalt"
          description = "External Secrets to sync secrets from infisical"
        }
        internal_ingress = {
          name        = "Internal Ingress"
          slug        = "boron"
          description = "Internal Ingress with cloudflared"
        }
        external_ingress = {
          name        = "External Ingress"
          slug        = "gold"
          description = "External Ingress with nginx"
        }
        scaler = {
          name        = "Pod Autoscaler"
          slug        = "iron"
          description = "KEDA scaler for pods"
        }
        cluster_scaler = {
          name        = "Cluster Scaler"
          slug        = "krypton"
          description = "Karpenter scaler for nodes"
        }
        cluster_issuer = {
          name        = "Cluster Issuer"
          slug        = "zinc"
          description = "Cluster Issuer for Certificate"
        }
        cert_manager = {
          name        = "Cert Manager"
          slug        = "sulfur"
          description = "Certificate Issuing operator"
        }
        reloader = {
          name        = "Reloader"
          slug        = "chlorine"
          description = "Reloader"
        }
        policy_engine = {
          name        = "Policy Engine"
          slug        = "argon"
          description = "Kyverno operator"
        }
        policies = {
          name        = "Policies"
          slug        = "sodium"
          description = "Kyverno policies"
        }
        otel_collector = {
          name        = "OpenTelemetry Collector"
          slug        = "silicon"
          description = "OpenTelemetry Collector"
        }
        otel_operator = {
          name        = "OpenTelemetry Operator"
          slug        = "lithium"
          description = "OpenTelemetry Operator"
        }
        external_dns = {
          name        = "External DNS"
          slug        = "tin"
          description = "External DNS"
        }
        vcluster = {
          name        = "Virtual Cluster"
          slug        = "iodine"
          description = "Virtual clusters with vcluster"
        }
      }
    }


    sulfone = {
      name = "Sulfone"
      slug = "sulfone"
      services = {
        iridium = {
          name        = "CyanPrint CLI"
          slug        = "iridium"
          description = "Rust-base CLI for CyanPrint to orchestrate the templating"
        }
        boron = {
          name        = "CyanPrint Executor"
          slug        = "boron"
          description = "Executor for CyanPrint to perform the actual templating"
        }
        zinc = {
          name        = "CyanPrint Registry"
          slug        = "zinc"
          description = "CyanPrint Registry for templates, processors and extensions"
        }

        argon = {
          name        = "CyanPrint Frontend"
          slug        = "argon"
          description = "CyanPrint Frontend for CyanPrint Registry"
        }
      }
    }
  }

  landscapes = {

    arceus = {
      name        = "Arceus"
      slug        = "arceus"
      description = "Global meta landscape-agnostic administrative environment"
    }

    pinsir = {
      name        = "Pinsir"
      slug        = "pinsir"
      description = "Continuous Integration"
    }

    lapras = {
      name        = "Lapras"
      slug        = "lapras"
      description = "Local development"
    }

    tauros = {
      name        = "Tauros"
      slug        = "tauros"
      description = "Local Development (Production Parity)"
    }

    absol = {
      name        = "Absol"
      slug        = "absol"
      description = "Test environment"

    }

    pichu = {
      name        = "Pichu"
      slug        = "pichu"
      description = "Singapore Development Environment"
    }

    pikachu = {
      name        = "Pikachu"
      slug        = "pikachu"
      description = "Singapore Staging Environment"
    }

    raichu = {
      name        = "Raichu"
      slug        = "raichu"
      description = "Singapore Production Environment"
    }

    suicune = {
      name        = "Suicune"
      slug        = "suicune"
      description = "Singapore administrative environment"
    }

    entei = {
      name        = "Entei"
      slug        = "entei"
      description = "Singapore physical landscape"
    }


  }

  infisical_landscapes = {
    a = {
      (local.landscapes.suicune.slug) = local.landscapes.suicune.name
    }
    v = {
      (local.landscapes.pichu.slug)   = local.landscapes.pichu.name
      (local.landscapes.pikachu.slug) = local.landscapes.pikachu.name
      (local.landscapes.raichu.slug)  = local.landscapes.raichu.name
    }
    p = {
      (local.landscapes.entei.slug) = local.landscapes.entei.name
    }
    l = {
      (local.landscapes.lapras.slug) = local.landscapes.lapras.name
      (local.landscapes.tauros.slug) = local.landscapes.tauros.name
      (local.landscapes.absol.slug)  = local.landscapes.absol.name
      (local.landscapes.pinsir.slug) = local.landscapes.pinsir.name
    }
  }

}