variable "disk_store" {
  type        = string
  description = "Name of the ESXi datastore"
  default     = "datastore1"
}

variable "virtual_network" {
  type        = string
  description = "ESXi port group name"
  default     = "VM Network"
}

variable "ssh_public_key" {
  type        = string
  description = "SSH public key injected into each node"
}

variable "nodes" {
  type = map(object({
    ip_address = string
  }))
  default = {
    "vault-node-01" = { ip_address = "192.168.1.230" }
    "vault-node-02" = { ip_address = "192.168.1.231" }
    "vault-node-03" = { ip_address = "192.168.1.232" }
  }
}

