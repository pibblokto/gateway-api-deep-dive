resource "helm_release" "gateway_test_workloads" {
  name             = local.gateway_test_workloads.release_name
  namespace        = local.gateway_test_workloads.namespace
  repository       = local.gateway_test_workloads.repository != "" ? local.gateway_test_workloads.repository : null
  chart            = local.gateway_test_workloads.chart
  version          = local.gateway_test_workloads.chart_version != "" ? local.gateway_test_workloads.chart_version : null
  create_namespace = true

  set = local.gateway_test_workloads.values
}

resource "helm_release" "gateway_test_routes" {
  name             = local.gateway_test_routes.release_name
  namespace        = local.gateway_test_routes.namespace
  repository       = local.gateway_test_routes.repository != "" ? local.gateway_test_routes.repository : null
  chart            = local.gateway_test_routes.chart
  version          = local.gateway_test_routes.chart_version != "" ? local.gateway_test_routes.chart_version : null
  create_namespace = true

  set = local.gateway_test_routes.values
}
