pipeline {
    agent any

    environment {
        GITHUB_USER            = 'malik200411'
        STUDENT_NAME           = 'MelekBenSaid'
        CLASS_NAME             = '4SSA12'
        PROJECT_NAME           = 'DevOpsApp'
        DOCKER_IMAGE           = "${GITHUB_USER}/studentmang-app"
        DOCKER_HUB_CREDENTIALS = 'dockerhub-credentials'
    }

    tools {
        maven 'M2_HOME'
        jdk   'JAVA_HOME'
    }

    stages {
        stage('1. Checkout SCM') {
            steps {
                echo "📥 Récupération du code source depuis GitHub (${GITHUB_USER}/${CLASS_NAME}-${STUDENT_NAME})..."
                checkout scm
            }
        }

        stage('2. Build & Test Backend (Maven)') {
            steps {
                echo '⚙️ Compilation et exécution des tests Maven...'
                dir('backend') {
                    sh 'mvn clean test'
                }
            }
        }

        stage('3. Package Backend JAR') {
            steps {
                echo '📦 Packaging du livrable Spring Boot (JAR)...'
                dir('backend') {
                    sh 'mvn package -DskipTests'
                }
                archiveArtifacts artifacts: 'backend/target/*.jar', fingerprint: true
            }
        }

        stage("4. Création de l'image Docker") {
            steps {
                echo "🐳 Construction de l'image Docker ${DOCKER_IMAGE}:latest..."
                sh "docker build -t studentmang-app:latest -t ${DOCKER_IMAGE}:latest ./backend"
            }
        }

        stage("5. Push de l'image sur Docker Hub") {
            steps {
                echo "📤 Publication de l'image ${DOCKER_IMAGE}:latest sur Docker Hub..."
                withCredentials([usernamePassword(credentialsId: DOCKER_HUB_CREDENTIALS, usernameVariable: 'DH_USER', passwordVariable: 'DH_PASS')]) {
                    sh 'echo "$DH_PASS" | docker login -u "$DH_USER" --password-stdin'
                    sh "docker push ${DOCKER_IMAGE}:latest"
                }
            }
        }
    }

    post {
        success {
            echo "✅ Pipeline DevOps pour Melek Ben Said (4SSA12) terminé avec SUCCÈS !"
        }
        failure {
            echo "❌ Échec du Pipeline DevOps. Vérifiez les logs."
        }
        always {
            cleanWs()
        }
    }
}
