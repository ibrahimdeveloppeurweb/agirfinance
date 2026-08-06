# 🚀 Commandes Utiles - AGIR Finance (GBAT-MICRO)

Ce fichier regroupe toutes les commandes indispensables pour gérer votre environnement de développement local (bases de données, microservices, logs).

---

## 1. 🐳 Gestion de l'Infrastructure (Bases de données, RabbitMQ, Redis)

Avant de lancer le moindre code Java, l'infrastructure doit être allumée. Ces commandes utilisent Docker.

* **Allumer toute l'infrastructure (à faire en début de journée) :**
  ```bash
  docker compose up -d
  ```
  *Explication : Lit le fichier `docker-compose.yml` et démarre PostgreSQL (qui contient vos 13 bases de données), RabbitMQ (messages), Redis (cache) et PgAdmin en arrière-plan sans bloquer le terminal.*

* **Éteindre toute l'infrastructure (à faire en fin de journée) :**
  ```bash
  docker compose down
  ```
  *Explication : Éteint proprement tous les conteneurs et libère la mémoire de votre ordinateur.*

* **Vérifier l'état de l'infrastructure :**
  ```bash
  docker compose ps
  ```
  *Explication : Affiche la liste des conteneurs allumés. Vous devez voir "Up" pour postgres, rabbitmq, redis et pgadmin.*

---

## 2. ☕ Gestion des Microservices (Java / Spring Boot)

Une fois que les bases de données sont allumées, vous pouvez lancer le code.

* **Démarrer tous les microservices (16 modules) :**
  ```bash
  ./start_business_services.sh
  ```
  *Explication : Exécute le script qui lance un par un (dans le bon ordre) tous vos microservices en arrière-plan.*

* **Arrêter tous les microservices :**
  ```bash
  for pid_file in logs/*.pid; do kill -9 $(cat $pid_file) 2>/dev/null || true; done
  ```
  *Explication : Lit tous les fichiers `.pid` (qui contiennent les identifiants des processus Java) et "tue" ces processus un par un pour tout éteindre.*

* **Recompiler tout le projet après une modification :**
  ```bash
  mvn clean package -DskipTests -T 1C
  ```
  *Explication : Demande à Maven de recompiler tous les microservices (et la common-lib) très rapidement en utilisant tous les cœurs de votre processeur (`-T 1C`), tout en ignorant les tests pour gagner du temps.*

---

## 3. 📝 Suivi des Erreurs et des Logs

Une fois que le projet tourne en arrière-plan, il faut pouvoir voir ce qui s'y passe.

* **Voir tous les logs en temps réel (La commande magique) :**
  ```bash
  tail -f logs/*.log
  ```
  *Explication : Affiche en direct tout ce qui s'écrit dans n'importe quel fichier `.log`. Si une erreur survient, elle apparaîtra ici avec le nom du module responsable (ex: `==> logs/credit-service.log <==`). Utilisez `Ctrl + C` pour quitter.*

* **Voir les logs d'un seul service (ex: gateway-service) :**
  ```bash
  tail -f logs/gateway-service.log
  ```

* **Vider tous les fichiers de logs (pour repartir sur un affichage propre) :**
  ```bash
  for log in logs/*.log; do > "$log"; done
  ```
  *Explication : Vide le texte de tous les fichiers `.log` sans les supprimer. Très pratique avant de tester une nouvelle fonctionnalité pour ne pas être pollué par les anciennes erreurs.*
