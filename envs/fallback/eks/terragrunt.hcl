terraform {
    source = "../../../modules/eks"
}

inputs = {
    cluster_name = "ml-fallback"
    region = "us-east-1"
    vpc_id = "vpc-xxxx"
    private_subnets = ["subnet-aaa", "subnet-bbb", "subnet-ccc"]
}
