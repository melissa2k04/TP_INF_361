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