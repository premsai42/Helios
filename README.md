Helios – Git-Driven Platform as a Service (PaaS) on AWS
Welcome to Helios, a self-service, Git-driven Platform as a Service built on Amazon Web Services. This project uses Terraform to automate the provisioning of a production-ready Kubernetes environment on AWS, designed to serve as the foundation for a fully automated CI/CD and application deployment system.

Overview
The goal of this infrastructure is to create a scalable and secure foundation for the Helios PaaS. The Terraform code in this repository will automatically provision a Virtual Private Cloud (VPC), an Elastic Kubernetes Service (EKS) cluster, and an Elastic Container Registry (ECR) to store application container images.

This setup significantly reduces the manual effort and time required for infrastructure provisioning, allowing developers to focus on building and deploying applications.

🏛️ Infrastructure Components
This Terraform configuration will deploy the following AWS resources:

VPC (Virtual Private Cloud): A logically isolated network environment for the PaaS. It includes:

Public and private subnets across multiple Availability Zones for high availability.

A NAT Gateway to allow instances in private subnets to access the internet.

Proper tagging for Kubernetes resource discovery.

EKS (Elastic Kubernetes Service): A managed Kubernetes service.

A robust EKS control plane.

Two managed node groups (application_nodes and system_nodes) with auto-scaling capabilities to run application workloads and system components separately.

Cluster logging enabled for observability and auditing.

ECR (Elastic Container Registry): A private, secure, and managed Docker container registry.

A dedicated repository for storing application images.

Image scanning enabled to check for software vulnerabilities.

🗂️ File Structure
The project is organized into several files to promote modularity and maintainability:

main.tf: The core file that defines the VPC, EKS, and ECR resources.

variables.tf: Declares all input variables for easy customization.

outputs.tf: Defines the outputs from the infrastructure (e.g., cluster endpoint, ECR URL).

provider.tf: Configures the AWS provider and Terraform version requirements.

terraform.tfvars.example: An example file for setting variable values. You should copy this to terraform.tfvars for your own deployment.

.gitignore: Prevents sensitive files, such as state files, from being committed to version control.

🚀 Getting Started
Follow these steps to deploy the Helios infrastructure.

Prerequisites
Ensure you have the following tools installed and configured:

Terraform: Version 1.0 or newer.

AWS CLI: Latest version, with your credentials configured.

kubectl: The Kubernetes command-line tool.

Deployment Steps
Clone the Repository

git clone <your-repository-url>
cd <repository-directory>

Configure AWS Credentials
Ensure your AWS CLI is configured with the necessary permissions to create the resources defined in the Terraform files. You can configure it by running:

aws configure

Create a Variables File
Copy the example variables file and customize it for your environment.

cp terraform.tfvars.example terraform.tfvars

Now, open terraform.tfvars and uncomment/edit the variables as needed (e.g., aws_region, project_name).

Initialize Terraform
This command initializes your Terraform workspace and downloads the required providers.

terraform init

Plan the Deployment
Review the changes Terraform will make to your infrastructure.

terraform plan

Apply the Configuration
This command will provision all the AWS resources. Type yes when prompted to confirm.

terraform apply

The process will take several minutes to complete.

🔌 Connecting to the EKS Cluster
Once the apply command is complete, you need to configure kubectl to communicate with your new cluster.

Update Kubeconfig
Use the AWS CLI to automatically update your kubeconfig file. The region and cluster name should match the values from your Terraform outputs.

aws eks --region $(terraform output -raw region) update-kubeconfig --name $(terraform output -raw eks_cluster_name)

Verify Connection
Test your connection to the cluster by listing the nodes.

kubectl get nodes

You should see the nodes from your EKS node groups in a Ready state.

🧹 Cleanup
To avoid ongoing charges, you can destroy all the resources created by this project when you are finished.

Important: This action is irreversible and will delete your entire EKS cluster, VPC, and all associated resources.

terraform destroy

Type yes when prompted to confirm the deletion.