# Étape 1 : Construction de l'application Angular
FROM node:22-alpine AS build
WORKDIR /app

# Copie et installation des dépendances
COPY package*.json ./
RUN npm ci --legacy-peer-deps || npm install

# Copie du code source et compilation
COPY . .
RUN npm run build -- --configuration production

# Étape 2 : Serveur web Nginx pour la diffusion
FROM nginx:alpine
# Nettoyage du répertoire par défaut
RUN rm -rf /usr/share/nginx/html/*

# Copie des fichiers compilés (supporte dist/frontend/browser ou dist/frontend)
COPY --from=build /app/dist/frontend/browser /usr/share/nginx/html/

# Copie de la configuration Nginx
COPY nginx.conf /etc/nginx/conf.d/default.conf

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
