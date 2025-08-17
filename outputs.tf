# ------------------------------------------------------------------------------
# HELIOS PaaS - OUTPUTS
#
# Description: Exports key information about the created resources. These values
#              are useful for configuring other systems (like CI/CD) or for
#              connecting to the cluster manually.
# ------------------------------------------------------------------------------

output "vpc_id" {
  description = "The ID of the created VPC."
  value       = module.vpc.vpc_id
}

output "eks_cluster_name" {
  description = "The name of the EKS cluster."
  value       = module.eks.cluster_name
}

output "eks_cluster_endpoint" {
  description = "The endpoint for the EKS cluster's Kubernetes API server."
  value       = module.eks.cluster_endpoint
}

output "ecr_repository_url" {
  description = "The URL of the ECR repository."
  value       = aws_ecr_repository.app_repo.repository_url
}

output "region" {
  description = "The AWS region the infrastructure is deployed in."
  value       = var.aws_region
}
