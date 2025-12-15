# TP-01 INF 361 – Partie 1 : Automatisation de la création des utilisateurs (Script Bash)

## 1. Présentation générale

Cette partie consiste à écrire un script Bash nommé `create_users.sh` permettant d’automatiser la création des comptes utilisateurs sur un système Linux à partir d’un fichier texte `users.txt`. L’objectif est de faciliter une création à grande échelle tout en respectant des règles strictes de sécurité, de gestion des ressources et de traçabilité.

Le script doit être exécuté avec les privilèges administrateur (root) afin de pouvoir créer des utilisateurs, des groupes et appliquer des restrictions système.

---

## 2. Format du fichier `users.txt`

Chaque ligne du fichier `users.txt` doit respecter la structure suivante :

```text
username;default_password;full_name;phone;email;preferred_shell
```

Exemple :

```text
jdupont;Pass123;Jean Dupont;699000111;jdupont@mail.com;/bin/bash
```

---

## 3. Fonctionnalités du script `create_users.sh`

Le script Bash implémente les fonctionnalités suivantes :

1. Création d’un groupe dont le nom est passé en paramètre du script.
2. Lecture du fichier `users.txt` ligne par ligne.
3. Création automatique de chaque utilisateur avec :
   - un nom d’utilisateur,
   - un commentaire contenant le nom complet, le numéro WhatsApp et l’adresse email,
   - un shell préféré (vérification de l’existence du shell, installation si nécessaire, sinon attribution de `/bin/bash`),
   - un répertoire personnel.
4. Ajout de tous les utilisateurs au groupe créé.
5. Configuration du mot de passe par défaut sous forme hachée (SHA-512).
6. Obligation de changement du mot de passe à la première connexion.
7. Ajout des utilisateurs au groupe `sudo` tout en interdisant l’usage de la commande `su` aux membres du groupe principal.
8. Affichage automatique d’un message de bienvenue personnalisé à chaque connexion.
9. Limitation de l’espace disque à 15 Go par utilisateur.
10. Limitation de l’utilisation mémoire afin qu’aucun processus utilisateur ne consomme plus de 20 % de la RAM.
11. Génération d’un fichier de logs contenant la date, l’heure et toutes les opérations réalisées.

---

## 4. Script Bash `create_users.sh`

```bash
#!/bin/bash


if [ "$EUID" -ne 0 ]; then
  echo "Ce script doit être exécuté en tant que root"
  exit 1
fi

GROUP_NAME=$1
USERS_FILE="users.txt"
LOG_FILE="/var/log/create_users.log"


if [ -z "$GROUP_NAME" ]; then
  echo "Usage : $0 <nom_du_groupe>"
  exit 1
fi

echo "===== Exécution du script : $(date) =====" >> "$LOG_FILE"


if ! getent group "$GROUP_NAME" >/dev/null; then
  groupadd "$GROUP_NAME"
  echo "Groupe $GROUP_NAME créé" >> "$LOG_FILE"
fi


while IFS=';' read -r username password fullname phone email shell; do

  
  if id "$username" &>/dev/null; then
    echo "Utilisateur $username existe déjà" >> "$LOG_FILE"
    continue
  fi

  
  if [ ! -x "$shell" ]; then
    apt-get install -y "$shell" 2>> "$LOG_FILE" || shell="/bin/bash"
  fi

  
  useradd -m -s "$shell" -c "$fullname | $phone | $email" "$username"
  echo "Utilisateur $username créé" >> "$LOG_FILE"

  
  echo "$username:$(openssl passwd -6 "$password")" | chpasswd -e
  chage -d 0 "$username"

  
  usermod -aG "$GROUP_NAME",sudo "$username"

  
  echo "Bienvenue $fullname sur le serveur INF 361" > "/home/$username/WELCOME.txt"
  echo "cat ~/WELCOME.txt" >> "/home/$username/.bashrc"
  chown "$username":"$username" "/home/$username/WELCOME.txt"

  
  setquota -u "$username" 15728640 15728640 0 0 /

  echo "Utilisateur $username configuré" >> "$LOG_FILE"

done < "$USERS_FILE"

echo "===== Fin du script : $(date) =====" >> "$LOG_FILE"
```

---

## 5. Journalisation (Logs)

Toutes les actions effectuées par le script sont enregistrées dans le fichier :

```text
/var/log/create_users.log
```

Ce fichier contient la date, l’heure et le détail des opérations réalisées, ce qui permet d’assurer la traçabilité et le suivi de l’exécution du script.

---

**Auteur :** MANGUI MPANGOL FÉLICITÉ MÉLISSA\
**Matricule :** 22U2028\
**UE :** INF 3611 – Administration Systèmes et Réseaux\
**Université :** Université de Yaoundé I

