# 🚀 Guide Complet du Projet DevOps — ESPRIT UP ASI
**Étudiant :** Melek Ben Said  
**Classe :** 4SSA12  
**GitHub :** malik200411  
**Nom du Dépôt :** `4SSA12-MelekBenSaid`  

---

## 🏗️ Architecture Réalisée

- **Code Source** : Spring Boot 4.1.0 (Backend REST) + Angular 22 (Frontend Web)
- **Base de données** : MySQL 8.0 conteneurisé
- **Gestionnaire de build** : Apache Maven (Backend) + npm (Frontend)
- **Qualité du code** : SonarQube avec JaCoCo
- **Intégration & Déploiement Continus (CI/CD)** : Jenkins (`Jenkinsfile` déclaratif)
- **Conteneurisation** : Dockerfile multi-stage (Spring & Angular) + Docker Compose
  - Images respectant le format : `MelekBenSaid_4SSA12_DevOpsApp-backend` et `MelekBenSaid_4SSA12_DevOpsApp-frontend`
- **Orchestration** : Kubernetes / Minikube (Manifests dans `k8s/`)
- **Supervision & Monitoring** : Prometheus (Collecte métriques Actuator) + Grafana (Dashboard)

---

## 📋 1. Commandes Maven (Étape 2 & 3 du sujet)

Depuis le dossier `backend` :
```bash
cd backend

# Nettoyage et compilation
mvn clean compile

# Exécution des tests unitaires
mvn test

# Packaging du livrable JAR
mvn package -DskipTests
```
Le fichier JAR généré se trouve dans `backend/target/backend-1.0.0.jar`.

---

## 🐙 2. Git — Format du Repository (Consigne a)

> **Format exigé :** `classe_nomEtudiant` ➡️ **`4SSA12-MelekBenSaid`**

```bash
# À la racine du projet
git init
git add .
git commit -m "feat: Projet DevOps complet - Melek Ben Said (4SSA12) avec Docker, Jenkins, SonarQube, Prometheus, Grafana, K8s"

# Lier et pousser vers votre GitHub malik200411
git branch -M main
git remote add origin https://github.com/malik200411/4SSA12-MelekBenSaid.git
git push -u origin main
```

---

## 🔍 3. Analyse de Qualité avec SonarQube (Étape 5)

1. Lancer SonarQube via Docker :
```bash
docker run -d --name sonarqube -p 9000:9000 sonarqube:lts-community
```
2. Accéder à SonarQube sur `http://localhost:9000` (identifiants par défaut : `admin` / `admin`).
3. Lancer l'analyse Maven depuis le dossier `backend` :
```bash
cd backend
mvn clean verify sonar:sonar \
  -Dsonar.projectKey=4SSA12-MelekBenSaid \
  -Dsonar.host.url=http://localhost:9000 \
  -Dsonar.login=admin \
  -Dsonar.password=admin
```

---

## ⚙️ 4. Automatisation avec Jenkins (Étape 6)

Le pipeline déclaratif complet est écrit dans le fichier `Jenkinsfile`.

### Étapes du Pipeline Jenkins :
1. **Checkout SCM** : Clone le dépôt `malik200411/4SSA12-MelekBenSaid`.
2. **Build & Test Backend** : Exécute `mvn clean test` et publie les rapports JUnit.
3. **SonarQube Analysis** : Analyse la qualité de code avec `mvn sonar:sonar`.
4. **Quality Gate** : Valide le seuil de qualité.
5. **Package Backend** : Construit le livrable JAR et l'archive.
6. **Build Frontend** : Installe les dépendances npm et compile Angular.
7. **Build Docker Images** : Construit les images Docker au format exigé :
   `MelekBenSaid_4SSA12_DevOpsApp-backend` et `MelekBenSaid_4SSA12_DevOpsApp-frontend`.
8. **Push to Docker Hub** : Pousse les images vers le registre Docker Hub.
9. **Continuous Deployment** : Déploie l'application automatiquement sur Docker / Kubernetes.

---

## 🐳 5. Livraison Continue avec Docker (Étape 7 & Consigne b)

> **Format exigé des images :** `nomprenom_classe_nomProjet`  
> ➡️ **`MelekBenSaid_4SSA12_DevOpsApp-backend`**  
> ➡️ **`MelekBenSaid_4SSA12_DevOpsApp-frontend`**

### Démarrage complet en 1 seule commande (Docker Compose) :
```bash
docker compose up -d --build
```

### Services démarrés :
| Service | Conteneur | Port d'accès | Description |
|---|---|---|---|
| **Frontend** | `angular-frontend` | `http://localhost:4200` | Application Angular |
| **Backend** | `spring-backend` | `http://localhost:8080` | API REST Spring Boot |
| **Base de données** | `mysql-db` | `localhost:3306` | MySQL 8.0 |
| **Qualité** | `sonarqube-server` | `http://localhost:9000` | SonarQube |
| **Métriques** | `prometheus-server` | `http://localhost:9090` | Prometheus |
| **Visualisation** | `grafana-dashboard` | `http://localhost:3000` | Grafana (admin/admin) |

---

## 📊 6. Monitoring Continu avec Prometheus & Grafana (Étape 8)

1. **Spring Boot Actuator** expose les métriques sur :
   `http://localhost:8080/actuator/prometheus`
2. **Prometheus** (`http://localhost:9090`) collecte ces métriques toutes les 5 secondes.
3. **Grafana** (`http://localhost:3000`) :
   - Data Source Prometheus pré-configurée automatiquement !
   - Dashboard JVM Micrometer prêt à l'emploi (ID 4701).

---

## ☸️ 7. Orchestration avec Kubernetes / Minikube (Amélioration)

Tous les manifests Kubernetes sont prêts dans le dossier `k8s/` :
```bash
# Démarrer Minikube
minikube start

# Déployer l'ensemble des PODs (MySQL, Backend, Frontend, Monitoring)
kubectl apply -f k8s/

# Vérifier les PODs et Services
kubectl get pods
kubectl get services

# Ouvrir l'application dans le navigateur
minikube service frontend
```
