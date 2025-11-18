terraform {
    source = "../../../modules/eks"
}

inputs = {
    cluster_name = "ml-primary"
    region = "eu-west-1"
    vpc_id = "vpc-xxxx"
    private_subnets = ["subnet-aaa", "subnet-bbb", "subnet-ccc"]
}

