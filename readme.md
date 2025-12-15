# TP-01 INF 361 – Administration Systèmes et Réseaux

## Présentation du projet

Ce projet est réalisé dans le cadre du **TP 1 du cours INF 3611 : Administration Systèmes et Réseaux**, dispensé en **Licence 3 Informatique** à la **Faculté des Sciences de l’Université de Yaoundé I**.

L’objectif principal est de mettre en place une **chaîne complète d’automatisation** pour la création et la gestion des comptes utilisateurs sur un serveur Linux, en utilisant successivement **Bash**, **Ansible** et **Terraform**.

Le projet vise à simuler un contexte réel d’administration système sur un **VPS Linux**, avec des exigences de sécurité, de gestion des ressources et de traçabilité.

---

## Objectifs du TP

- Automatiser la création d’utilisateurs Linux à grande échelle
- Renforcer la sécurité du service SSH
- Gérer les groupes, les permissions et les restrictions d’accès
- Limiter l’utilisation des ressources système (disque, mémoire)
- Personnaliser l’environnement utilisateur
- Utiliser des outils modernes d’Infrastructure-as-Code
- Documenter proprement un projet d’administration système

---

## Technologies utilisées

- **Linux (Ubuntu/Debian)**
- **Bash scripting**
- **Ansible**
- **Terraform**
- **OpenSSH**
- **Git & GitHub**

---

## Organisation du projet

```text
TP-INF-361/
├── partie-0/
│   └── PARTIE_0_SSH.md
├── partie-1/
│   ├── PARTIE_1_SCRIPT_BASH.md
│   ├── create_users.sh
│   └── users.txt
├── partie-2/
│   ├── PARTIE_2_ANSIBLE.md
│   ├── create_users.yml
│   ├── inventory.ini
│   └── users.yml
├── partie-3/
│   ├── PARTIE_3_TERRAFORM.md
│   ├── main.tf
│   ├── variables.tf
│   └── terraform.tfvars
└── README.md
```

---

## Description des parties

###  Partie 0 : Sécurisation du service SSH

Cette partie décrit la procédure correcte de modification de la configuration SSH, les risques encourus en cas de mauvaise manipulation, ainsi que les principaux paramètres de sécurité permettant de renforcer la protection du serveur.

 Fichier : `partie-0/PARTIE_0_SSH.md`

---

###  Partie 1 : Script Bash d’automatisation

Un script Bash nommé `create_users.sh` est développé pour :

- créer automatiquement des utilisateurs à partir d’un fichier `users.txt`,
- gérer les groupes et les permissions,
- forcer le changement de mot de passe à la première connexion,
- limiter l’espace disque et les ressources,
- afficher un message de bienvenue personnalisé,
- générer des logs d’exécution.

 Fichiers :

- `partie-1/create_users.sh`
- `partie-1/users.txt`
- `partie-1/PARTIE_1_SCRIPT_BASH.md`

---

###  Partie 2 : Automatisation avec Ansible

Cette partie reproduit toutes les fonctionnalités du script Bash à l’aide d’un **playbook Ansible**, permettant une gestion idempotente et plus industrielle des utilisateurs.

Le playbook assure également l’**envoi automatique d’un email personnalisé** à chaque utilisateur après la création de son compte.

📄 Fichiers :

- `partie-2/create_users.yml`
- `partie-2/inventory.ini`
- `partie-2/users.yml`
- `partie-2/PARTIE_2_ANSIBLE.md`

---

###  Partie 3 : Exécution avec Terraform

Terraform est utilisé pour automatiser l’exécution du script Bash sur un serveur distant via SSH. Cette approche permet d’intégrer la création des utilisateurs dans une logique d’Infrastructure-as-Code.

 Fichiers :

- `partie-3/main.tf`
- `partie-3/variables.tf`
- `partie-3/terraform.tfvars`
- `partie-3/PARTIE_3_TERRAFORM.md`

---

##  Instructions d’exécution (résumé)

### Script Bash

```bash
sudo ./create_users.sh students-inf-361
```

### Ansible

```bash
ansible-playbook -i inventory.ini create_users.yml
```

### Terraform

```bash
terraform init
terraform apply
```

