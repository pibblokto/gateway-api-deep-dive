resource "helm_release" "cert_manager" {
  name             = local.cert_manager.release_name
  namespace        = local.cert_manager.namespace
  repository       = local.cert_manager.repository != "" ? local.cert_manager.repository : null
  chart            = local.cert_manager.chart
  version          = local.cert_manager.chart_version != "" ? local.cert_manager.chart_version : null
  create_namespace = true

  set = local.cert_manager.values
}

resource "helm_release" "envoy_proxy" {
    name             = local.envoy_proxy.release_name
    namespace        = local.envoy_proxy.namespace
    repository       = local.envoy_proxy.repository != "" ? local.envoy_proxy.repository : null
    chart            = local.envoy_proxy.chart
    version          = local.envoy_proxy.chart_version != "" ? local.envoy_proxy.chart_version : null
    create_namespace = true

    set = local.envoy_proxy.values
    depends_on = [ helm_release.cert_manager ]
}

resource "helm_release" "gateway_infra" {
    name             = local.gateway_infra.release_name
    namespace        = local.gateway_infra.namespace
    repository       = local.gateway_infra.repository != "" ? local.gateway_infra.repository : null
    chart            = local.gateway_infra.chart
    version          = local.gateway_infra.chart_version != "" ? local.gateway_infra.chart_version : null
    create_namespace = true

    set = local.gateway_infra.values
    depends_on = [ helm_release.envoy_proxy ]
}

resource "helm_release" "external_dns" {
  name             = local.external_dns.release_name
  namespace        = local.external_dns.namespace
  repository       = local.external_dns.repository != "" ? local.external_dns.repository : null
  chart            = local.external_dns.chart
  version          = local.external_dns.chart_version != "" ? local.external_dns.chart_version : null
  create_namespace = true
  
  set    = local.external_dns.values
  values = [file(local.external_dns.values_file)]

  depends_on = [ helm_release.gateway_infra ]
}
