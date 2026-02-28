# Configure the Terraform runtime requirements.
terraform {
  required_version = ">= 1.1.0"

  required_providers {
    # Azure Resource Manager provider and version
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.0.2"
    }
    cloudinit = {
      source  = "hashicorp/cloudinit"
      version = "2.3.3"
    }
  }
}

# Define providers and their config params
provider "azurerm" {
  # Leave the features block empty to accept all defaults
  features {}
}

provider "cloudinit" {
  # Configuration options
}

#################################
# Variables
#################################

variable "labelPrefix" {
  description = "Prefix for all resource names"
  type        = string
  default     = "nyab0008"
}

variable "region" {
  description = "Azure region"
  type        = string
  default     = "Canada Central"
}

variable "admin_nyab0008" {
  description = "Admin username for the VM"
  type        = string
  default     = "azureuser"
}