terraform {
  required_version = ">= 1.3.0"
  required_providers {
    esxi = {
      source  = "josenk/esxi"
      version = "~> 1.10.3"
    }
  }
}

provider "esxi" {
  esxi_hostname = "192.168.1.211"
  esxi_hostport = "22"
  esxi_hostssl  = "443"
  esxi_username = "tfuser"
  esxi_password = "vHY.5CoDMD"
}

resource "esxi_guest" "cluster_node" {
  for_each       = var.nodes
  guest_name     = each.key
  disk_store     = var.disk_store
  boot_disk_size = "70"
  boot_disk_type = "thin"
  memsize        = "2048"
  numvcpus       = "2"
  power          = "on"
  ovf_source     = "/Users/jfall/downloads/terraform_test/ubuntu-24.04-server-cloudimg-amd64.ova"

  network_interfaces {
    virtual_network = var.virtual_network
    nic_type        = "vmxnet3"
  }

  ovf_properties {
    key   = "instance-id"
    value = each.key
  }

  ovf_properties {
    key   = "hostname"
    value = each.key
  }

  ovf_properties {
    key   = "public-keys"
    value = var.ssh_public_key
  }


  ovf_properties {
    key   = "user-data"
    value = base64encode(templatefile("${path.module}/userdata.yaml.tftpl", {
      hostname       = each.key
      ip_address     = each.value.ip_address
      ssh_public_key = var.ssh_public_key
    }))
  }
}

