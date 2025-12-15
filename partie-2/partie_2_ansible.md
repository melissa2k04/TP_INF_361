# TP-01 INF 361 – Partie 2 : Automatisation de la création des utilisateurs avec Ansible

## 1. Présentation générale

Dans cette partie, l’objectif est de reproduire exactement les mêmes opérations réalisées dans la Partie 1 (script Bash), mais en utilisant **Ansible**, un outil d’automatisation et d’Infrastructure-as-Code. L’utilisation d’Ansible permet une gestion centralisée, idempotente et plus industrielle de la configuration du système.

Le playbook Ansible assure la création des utilisateurs, la gestion des groupes, la sécurisation du système et l’envoi automatique d’un email personnalisé à chaque utilisateur après la création de son compte.

---

## 2. Fichier d’inventaire Ansible `inventory.ini`

```ini
[servers]
vps ansible_host=SERVER_IP ansible_user=root
```

Ce fichier permet de définir le serveur cible sur lequel le playbook sera exécuté.

---

## 3. Fichier de données utilisateurs `users.yml`

```yaml
users:
  - username: jdupont
    password: Pass123
    fullname: Jean Dupont
    phone: 699000111
    email: jdupont@mail.com
    shell: /bin/bash
```

Ce fichier remplace le fichier `users.txt` utilisé dans le script Bash et facilite la manipulation des données avec Ansible.

---

## 4. Playbook Ansible `create_users.yml`

```yaml
---
- name: Création et configuration des utilisateurs INF 361
  hosts: servers
  become: true
  vars:
    group_name: students-inf-361
    disk_quota: 15G

  tasks:

    - name: Créer le groupe principal
      group:
        name: "{{ group_name }}"
        state: present

    - name: Créer les utilisateurs
      user:
        name: "{{ item.username }}"
        comment: "{{ item.fullname }} | {{ item.phone }} | {{ item.email }}"
        shell: "{{ item.shell | default('/bin/bash') }}"
        groups: "{{ group_name }},sudo"
        append: yes
        password: "{{ item.password | password_hash('sha512') }}"
        state: present
        create_home: yes
      loop: "{{ users }}"

    - name: Forcer le changement de mot de passe à la première connexion
      command: chage -d 0 {{ item.username }}
      loop: "{{ users }}"

    - name: Créer le message de bienvenue
      copy:
        dest: "/home/{{ item.username }}/WELCOME.txt"
        content: "Bienvenue {{ item.fullname }} sur le serveur INF 361"
        owner: "{{ item.username }}"
        group: "{{ item.username }}"
        mode: '0644'
      loop: "{{ users }}"

    - name: Afficher le message de bienvenue à la connexion
      lineinfile:
        path: "/home/{{ item.username }}/.bashrc"
        line: "cat ~/WELCOME.txt"
        create: yes
      loop: "{{ users }}"

    - name: Appliquer les quotas disque (15 Go)
      command: setquota -u {{ item.username }} 15728640 15728640 0 0 /
      loop: "{{ users }}"

    - name: Envoyer un email de bienvenue
      mail:
        host: localhost
        port: 25
        to: "{{ item.email }}"
        subject: "Accès au serveur INF 361"
        body: |
          Bonjour {{ item.fullname }},

          Votre compte a été créé avec succès.

          Informations de connexion :
          - Adresse IP du serveur : {{ ansible_host }}
          - Port SSH : 22
          - Nom d’utilisateur : {{ item.username }}
          - Mot de passe initial : {{ item.password }}

          Connexion SSH :
          ssh {{ item.username }}@{{ ansible_host }}

          Ajout de votre clé SSH :
          ssh-copy-id {{ item.username }}@{{ ansible_host }}

          Cordialement,
          Administration Système
      loop: "{{ users }}"
```

---

## 5. Envoi automatique des emails

Le module `mail` d’Ansible est utilisé pour envoyer un email personnalisé à chaque utilisateur immédiatement après la création de son compte. L’email contient les informations essentielles pour la première connexion au serveur.

---

## 6. Conclusion

Ce playbook Ansible permet d’automatiser entièrement la création et la configuration des utilisateurs tout en respectant les exigences de sécurité, de personnalisation et de traçabilité. Il constitue une solution plus robuste et maintenable que le script Bash pour une gestion à grande échelle.

---

**Auteur :** MANGUI MPANGOL FÉLICITÉ MÉLISSA\
**Matricule :** 22U2028\
**UE :** INF 3611 – Administration Systèmes et Réseaux\
**Université :** Université de Yaoundé I

