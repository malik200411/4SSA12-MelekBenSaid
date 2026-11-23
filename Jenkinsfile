pipeline {
    agent any

    environment {
        // Paramètres personnalisés - Melek Ben Said / Classe 4SSA12
        // Format image Docker exigé : nomprenom_classe_nomProjet
        GITHUB_USER            = 'malik200411'
        STUDENT_NAME           = 'MelekBenSaid'
        CLASS_NAME             = '4SSA12'
        PROJECT_NAME           = 'DevOpsApp'
        BACKEND_IMAGE_NAME     = "${STUDENT_NAME}_${CLASS_NAME}_${PROJECT_NAME}-backend"
        FRONTEND_IMAGE_NAME    = "${STUDENT_NAME}_${CLASS_NAME}_${PROJECT_NAME}-frontend"
        DOCKER_HUB_CREDENTIALS = 'dockerhub-credentials'
        SONARQUBE_SERVER       = 'SonarQube'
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
            post {
                always {
                    junit 'backend/target/surefire-reports/*.xml'
                }
            }
        }

        stage('3. SonarQube Analysis') {
            steps {
                echo '🔍 Analyse de la qualité du code avec SonarQube...'
                dir('backend') {
                    withSonarQubeEnv(SONARQUBE_SERVER) {
                        sh 'mvn sonar:sonar -Dsonar.projectKey=4SSA12-MelekBenSaid'
                    }
                }
            }
        }

        stage('4. Quality Gate') {
            steps {
                echo '🚦 Vérification du Quality Gate SonarQube...'
                timeout(time: 2, unit: 'MINUTES') {
                    waitForQualityGate abortPipeline: false
                }
            }
        }

        stage('5. Package Backend JAR') {
            steps {
                echo '📦 Packaging du livrable Spring Boot (JAR)...'
                dir('backend') {
                    sh 'mvn package -DskipTests'
                }
                archiveArtifacts artifacts: 'backend/target/*.jar', fingerprint: true
            }
        }

        stage('6. Build Frontend (Angular)') {
            steps {
                echo '🅰️ Installation et compilation du frontend Angular...'
                dir('frontend') {
                    sh 'npm install'
                    sh 'npm run build -- --configuration production'
                }
            }
        }

        stage('7. Build Docker Images') {
            steps {
                echo "🐳 Construction des images Docker (${BACKEND_IMAGE_NAME} & ${FRONTEND_IMAGE_NAME})..."
                script {
                    sh "docker build -t ${BACKEND_IMAGE_NAME}:${BUILD_NUMBER} -t ${BACKEND_IMAGE_NAME}:latest ./backend"
                    sh "docker build -t ${FRONTEND_IMAGE_NAME}:${BUILD_NUMBER} -t ${FRONTEND_IMAGE_NAME}:latest ./frontend"
                }
            }
        }

        stage('8. Push to Docker Hub') {
            steps {
                echo '📤 Envoi des images vers Docker Hub...'
                script {
                    catchError(buildResult: 'SUCCESS', stageResult: 'UNSTABLE') {
                        withCredentials([usernamePassword(credentialsId: DOCKER_HUB_CREDENTIALS, usernameVariable: 'DH_USER', passwordVariable: 'DH_PASS')]) {
                            sh 'echo "$DH_PASS" | docker login -u "$DH_USER" --password-stdin'
                            sh "docker push ${BACKEND_IMAGE_NAME}:${BUILD_NUMBER}"
                            sh "docker push ${BACKEND_IMAGE_NAME}:latest"
                            sh "docker push ${FRONTEND_IMAGE_NAME}:${BUILD_NUMBER}"
                            sh "docker push ${FRONTEND_IMAGE_NAME}:latest"
                        }
                    }
                }
            }
        }

        stage('9. Continuous Deployment') {
            steps {
                echo '🚀 Déploiement continu automatique...'
                script {
                    sh 'docker compose down || true'
                    sh 'docker compose up -d mysql backend frontend'
                    
                    sh '''
                        if command -v kubectl >/dev/null 2>&1; then
                            echo "Déploiement Kubernetes..."
                            kubectl apply -f k8s/
                        fi
                    '''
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
