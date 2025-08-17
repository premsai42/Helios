# ------------------------------------------------------------------------------
# HELIOS PaaS - VARIABLE DECLARATIONS
#
# Description: Defines input variables for the Terraform configuration to allow
#              for easy customization without modifying the core code.
# ------------------------------------------------------------------------------

variable "aws_region" {
  description = "The AWS region where all resources will be provisioned."
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "The base name for the project, used for naming and tagging resources."
  type        = string
  default     = "helios-paas"
}

variable "cluster_version" {
  description = "The Kubernetes version for the EKS cluster."
  type        = string
  default     = "1.29"
}

variable "vpc_cidr" {
  description = "The CIDR block for the VPC."
  type        = string
  default     = "10.0.0.0/16"
}
