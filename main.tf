# ------------------------------------------------------------------------------
# HELIOS PaaS - MAIN INFRASTRUCTURE
#
# Description: This is the central configuration file that defines the main
#              resources for the PaaS: VPC, EKS Cluster, and ECR Repository.
# ------------------------------------------------------------------------------

# -- Data Sources --
# Fetches available availability zones for dynamic subnet creation.
data "aws_availability_zones" "available" {}

# -- Locals --
# Defines local variables for consistent naming and tagging.
locals {
  cluster_name = "${var.project_name}-eks-cluster"
  tags = {
    Project     = var.project_name
    ManagedBy   = "Terraform"
    Environment = "production"
  }
}

# ------------------------------------------------------------------------------
# SECTION 1: NETWORKING (VPC)
# ------------------------------------------------------------------------------
module "vpc" {
  source  = "terraform-aws-modules/vpc/aws"
  version = "5.5.2"

  name = "${var.project_name}-vpc"
  cidr = var.vpc_cidr

  azs             = data.aws_availability_zones.available.names
  private_subnets = ["10.0.1.0/24", "10.0.2.0/24"]
  public_subnets  = ["10.0.101.0/24", "10.0.102.0/24"]

  enable_nat_gateway   = true
  single_nat_gateway   = true
  enable_dns_hostnames = true

  public_subnet_tags = {
    "kubernetes.io/cluster/${local.cluster_name}" = "shared"
    "kubernetes.io/role/elb"                      = "1"
  }

  private_subnet_tags = {
    "kubernetes.io/cluster/${local.cluster_name}" = "shared"
    "kubernetes.io/role/internal-elb"             = "1"
  }

  tags = local.tags
}

# ------------------------------------------------------------------------------
# SECTION 2: EKS KUBERNETES CLUSTER
# ------------------------------------------------------------------------------
module "eks" {
  source  = "terraform-aws-modules/eks/aws"
  version = "20.8.4"

  cluster_name    = local.cluster_name
  cluster_version = var.cluster_version

  vpc_id     = module.vpc.vpc_id
  subnet_ids = module.vpc.private_subnets

  eks_managed_node_group_defaults = {
    ami_type = "AL2_x86_64"
  }

  eks_managed_node_groups = {
    application_nodes = {
      min_size       = 2
      max_size       = 5
      desired_size   = 3
      instance_types = ["t3.medium"]
      capacity_type  = "ON_DEMAND"
      labels = {
        "role" = "application"
      }
    }
    system_nodes = {
      min_size       = 1
      max_size       = 3
      desired_size   = 2
      instance_types = ["t3.small"]
      capacity_type  = "ON_DEMAND"
      labels = {
        "role" = "system"
      }
    }
  }

  cluster_enabled_log_types = ["api", "audit", "authenticator", "controllerManager", "scheduler"]

  tags = local.tags
}

# ------------------------------------------------------------------------------
# SECTION 3: ECR (ELASTIC CONTAINER REGISTRY)
# ------------------------------------------------------------------------------
resource "aws_ecr_repository" "app_repo" {
  name                 = "${var.project_name}/app-repository"
  image_tag_mutability = "MUTABLE"

  image_scanning_configuration {
    scan_on_push = true
  }

  tags = local.tags
}
