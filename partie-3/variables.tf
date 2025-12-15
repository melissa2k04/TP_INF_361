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