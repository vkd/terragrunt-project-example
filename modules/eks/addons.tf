# Metrics Server
resource "helm_release" "metrics_server" {
    name = "metrics-server"
    repository = "https://kubernetes-sigs.github.io/metrics-server/"
    chart = "metrics-server"
    namespace = "kube-system"
}

# Cluster Autoscaler
resource "helm_release" "cluster_autoscaler" {
    name = "cluster-autoscaler"
    repository = "https://kubernetes.github.io/autoscaler"
    chart = "cluster-autoscaler"
    namespace = "kube-system"

    # values = [...]
}
