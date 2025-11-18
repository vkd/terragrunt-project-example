module "eks" {
    source  = "terraform-aws-modules/eks/aws"
    version = "~> 21.0"

    name = var.cluster_name
    kubernetes_version = "1.33"

    vpc_id = var.vpc_id
    subnet_ids = var.private_subnets

    # creates OIDC provider with audience
    enable_irsa = true

    # separate node groups with and without GPU
    # and we will use 'taints' to run certain jobs on
    # GPU nodes.
    eks_managed_node_groups = {
        cpu = {
            desired_size = 3
            min_size = 3
            max_size = 10
            instance_types = ["m6i.xlarge"]
        }

        gpu = {
            desired_size = 0
            min_size = 0
            max_size = 8
            instance_types = ["g5.2xlarge"]
            labels = {
                "accelerator" = "nvidia"
            }
            taint = {
                key = "nvidia.com/gpu"
                value = "true"
                effect = "NoSchedule"
            }
        }
    }
}
