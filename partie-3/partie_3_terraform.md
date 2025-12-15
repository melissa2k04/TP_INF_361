# TP-01 INF 361 – Partie 3 : Exécution du script de création d’utilisateurs avec Terraform

## 1. Présentation générale

Cette partie vise à utiliser **Terraform** afin d’exécuter automatiquement le script Bash de création des utilisateurs (`create_users.sh`). Terraform est un outil d’Infrastructure-as-Code (IaC) permettant de décrire et d’automatiser des actions système de manière reproductible.

Dans ce TP, Terraform n’est pas utilisé pour créer l’infrastructure elle-même, mais pour **orchestrer l’exécution du script Bash** sur un serveur Linux distant, ce qui permet d’industrialiser le déploiement.

---

## 2. Fichier des variables `variables.tf`

```hcl
variable "server_ip" {
  description = "Adresse IP du serveur cible"
  type        = string
}

variable "ssh_user" {
  description = "Utilisateur SSH"
  type        = string
  default     = "root"
}

variable "private_key_path" {
  description = "Chemin vers la clé privée SSH"
  type        = string
}

variable "group_name" {
  description = "Nom du groupe à créer"
  type        = string
  default     = "students-inf-361"
}
```

---

## 3. Fichier principal Terraform `main.tf`

```hcl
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
```

---

## 4. Fichier `terraform.tfvars`

```hcl
server_ip       = "192.168.1.100"
private_key_path = "/home/user/.ssh/id_rsa"
```

Ce fichier permet de fournir les valeurs réelles des variables sans les inscrire directement dans le code Terraform.

---

## 5. Exécution de Terraform

Les commandes suivantes permettent d’exécuter le déploiement :

```bash
terraform init
terraform plan
terraform apply
```

Après validation, Terraform se connecte au serveur distant via SSH, transfère le script Bash ainsi que le fichier des utilisateurs, puis exécute automatiquement le script.

---

## 6. Avantages de l’utilisation de Terraform

- Automatisation complète du déploiement
- Reproductibilité des configurations
- Intégration facile avec Bash et Ansible
- Approche Infrastructure-as-Code professionnelle

---

## 7. Conclusion

L’utilisation de Terraform permet d’industrialiser l’exécution du script de création des utilisateurs. Combiné avec Bash et Ansible, Terraform offre une chaîne complète d’automatisation répondant aux exigences modernes d’administration systèmes et réseaux.

---

**Auteur :** MANGUI MPANGOL FÉLICITÉ MÉLISSA\
**Matricule :** 22U2028\
**UE :** INF 3611 – Administration Systèmes et Réseaux\
**Université :** Université de Yaoundé I

