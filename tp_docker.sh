#!/bin/bash
set -e

echo "=================================================="
echo "1. Contenu du Dockerfile (CAPTURE 1)"
echo "=================================================="
cat backend/Dockerfile
echo ""
read -p "👉 Prends la CAPTURE 1 puis appuie sur [Entrée]..."

echo ""
echo "=================================================="
echo "2. Construction de l'image Docker (CAPTURE 2)"
echo "=================================================="
cd backend
docker build -t studentmang-app .
docker images | grep studentmang-app
echo ""
read -p "👉 Prends la CAPTURE 2 puis appuie sur [Entrée]..."

echo ""
echo "=================================================="
echo "3. Lancement et vérification du conteneur (CAPTURE 3)"
echo "=================================================="
docker rm -f studentmang-container 2>/dev/null || true
docker run -d -p 8085:8080 --name studentmang-container studentmang-app
sleep 5
docker ps | grep studentmang-container
echo ""
read -p "👉 Prends la CAPTURE 3 puis appuie sur [Entrée]..."

echo ""
echo "=================================================="
echo "4. Test d'accès à l'application (CAPTURE 4)"
echo "=================================================="
echo "Attente du démarrage de Spring Boot (15s)..."
sleep 15
echo "Test sur http://localhost:8085/entreprise/all :"
curl -i http://localhost:8085/entreprise/all || true
echo ""
echo "👉 Ouvre http://localhost:8085/entreprise/all dans ton navigateur (ou prends le terminal) pour CAPTURE 4."
read -p "Appuie sur [Entrée] pour nettoyer le conteneur..."

echo ""
echo "=================================================="
echo "5. Nettoyage du conteneur de test"
echo "=================================================="
docker stop studentmang-container
docker rm studentmang-container
echo "✅ Conteneur nettoyé."

echo ""
echo "=================================================="
echo "6. Push vers Docker Hub (CAPTURE 5)"
echo "=================================================="
docker tag studentmang-app malik200411/studentmang-app:latest
docker login -u malik200411
docker push malik200411/studentmang-app:latest
echo ""
echo "✅ Terminé ! Prends la CAPTURE 5 (docker push + page hub.docker.com)."
