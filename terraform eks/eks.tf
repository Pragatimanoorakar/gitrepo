module "eks" {

  source = "terraform-aws-modules/eks/aws"
  version = "20.31.6"

  cluster_name = local.name
  cluster_version = "1.31"
  cluster_endpoint_public_access = true

  vpc_id = module.vpc.vpc_id
  subnet_ids = module.vpc.private_subnets
  control_plane_subnet_ids = module.vpc.intra_subnets
  eks_managed_node_group_defaults = {
    instance_types = ["t2.micro"]
    attach_cluster_primary_security_group = true
  }

  eks_managed_node_groups = {

  two-cluster-ng = {
    max_size = 10
    desired_size = 2

    capacity = "spot"
  }
  }

  tags = {
    Environment = local.env
    Terraform = "true"
  }
}
