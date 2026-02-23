locals {
    gateway_test_workloads = {
        release_name  = "gateway-test-workloads"
        namespace     = "gateway-test-workloads"
        repository    = "charts/"
        chart         = "gateway-test-workloads"
        chart_version = "0.0.1"
        values        = []
    }

    gateway_test_routes = {
        release_name  = "gateway-test-routes"
        namespace     = "gateway-test-routes"
        repository    = "charts/"
        chart         = "gateway-test-routes"
        chart_version = "0.0.1"
        values        = []
    }

}
