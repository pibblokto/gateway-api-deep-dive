locals {
    cert_manager = {
        release_name         = "cert-manager"
        namespace            = "cert-manager"
        repository           = "https://charts.jetstack.io"
        chart                = "cert-manager"
        chart_version        = "1.19.3"
        values               = [
            {
                name  = "installCRDs"
                value = true
            }
        ]
    }

    external_dns = {
        release_name  = "external-dns"
        namespace     = "envoy-gateway"
        repository    = "https://kubernetes-sigs.github.io/external-dns/"
        chart         = "external-dns"
        chart_version = "1.20.0"
        
        values      = []
        values_file = "values/external-dns.yaml"
    }

    envoy_proxy = {
        release_name         = "envoy-proxy"
        namespace            = "envoy-gateway-system"
        repository           = "oci://docker.io/envoyproxy"
        chart                = "gateway-helm"
        chart_version        = "v0.0.0-latest"
        values = [
            {
                name  = "extensionApis.enableBackend"
                value = true
            },
            {
                name  = "extensionApis.enableEnvoyPatchPolicy"
                value = true
            },
        ]
    }

    gateway_infra = {
        release_name         = "gateway-infra"
        namespace            = "envoy-gateway"
        repository           = "charts/"
        chart                = "gateway-infra"
        chart_version        = "0.0.1"
        values = [
            {
                name  = "cloudflare.apiToken"
                value = var.cloudflare_token
            },
        ]
    }
}
