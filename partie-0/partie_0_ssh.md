# TP-01 INF 361 – Partie 0 : Sécurisation et modification du service SSH

## 1. Procédure correcte pour modifier la configuration du service SSH

La modification de la configuration du service SSH doit suivre une procédure stricte afin d’éviter toute interruption d’accès au serveur, en particulier lorsqu’il s’agit d’un serveur distant (VPS).

Tout d’abord, il faut se connecter au serveur avec un compte disposant des privilèges administrateur. Ensuite, le fichier de configuration principal du service SSH, situé généralement dans `/etc/ssh/sshd_config`, doit être ouvert avec un éditeur de texte en mode administrateur.

Avant d’effectuer toute modification, il est indispensable de sauvegarder le fichier original afin de pouvoir le restaurer en cas d’erreur. Après la modification des paramètres souhaités, il est recommandé de vérifier la cohérence de la configuration. Enfin, le service SSH doit être rechargé ou redémarré pour appliquer les changements, tout en conservant une session SSH ouverte afin de tester la nouvelle configuration avant de fermer la session initiale.

---

## 2. Principal risque encouru si la procédure n’est pas respectée

Le principal risque est la perte totale de l’accès distant au serveur. Une erreur de configuration, comme une mauvaise syntaxe, un port incorrect ou la désactivation involontaire des méthodes d’authentification, peut empêcher le service SSH de démarrer correctement.

Dans le cas d’un serveur hébergé dans le cloud, cette situation peut rendre le système complètement inaccessible et nécessiter une intervention via la console du fournisseur ou, dans les cas extrêmes, une réinstallation complète du serveur.

---

## 3. Paramètres de sécurité SSH à modifier pour renforcer la sécurité

### a) `PermitRootLogin no`

Ce paramètre interdit la connexion directe de l’utilisateur `root` via SSH. Il permet de réduire les risques d’attaques par force brute ciblant le compte administrateur.

### b) `PasswordAuthentication no`

La désactivation de l’authentification par mot de passe impose l’utilisation de clés SSH. Les clés SSH offrent un niveau de sécurité plus élevé et protègent efficacement contre les attaques par dictionnaire.

### c) `Port <numéro_non_standard>`

Le changement du port SSH par défaut (22) permet de limiter les attaques automatisées ciblant les services SSH. Bien que ce ne soit pas une protection absolue, cela réduit considérablement les tentatives de connexion non autorisées.

### d) `MaxAuthTries 3`

Ce paramètre limite le nombre de tentatives d’authentification autorisées par connexion. Il permet de bloquer rapidement les attaques par force brute.

### e) `AllowUsers` ou `AllowGroups`

Ces directives permettent de restreindre l’accès SSH à une liste précise d’utilisateurs ou de groupes. Cela renforce la sécurité en limitant l’accès uniquement aux comptes autorisés.

---

**Auteur :** **MANGUI MPANGOL FÉLICITÉ MÉLISSA** 

**Matricule : 22U2028**\
**UE INF 3611 – Administration Systèmes et Réseaux**\
**Université :** Université de Yaoundé I

