terraform {
  required_providers {
    null = {
      source  = "hashicorp/null"
      version = ">= 3.0"
    }
  }
}

provider "null" {}

resource "null_resource" "create_users" {

  connection {
    type        = "ssh"
    user        = var.ssh_user
    host        = var.server_ip
    private_key = file(var.private_key_path)
  }

  provisioner "file" {
    source      = "../partie-1/create_users.sh"
    destination = "/root/create_users.sh"
  }

  provisioner "file" {
    source      = "../partie-1/users.txt"
    destination = "/root/users.txt"
  }

  provisioner "remote-exec" {
    inline = [
      "chmod +x /root/create_users.sh",
      "/root/create_users.sh ${var.group_name}"
    ]
  }
}