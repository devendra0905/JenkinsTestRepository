pipeline {
    agent any

    parameters {
        choice(name: 'ENVIRONMENT', choices: ['Staging', 'Production'], description: 'Select target environment')
        string(name: 'BRANCH_NAME', defaultValue: 'master', description: 'Git branch to build')
        booleanParam(name: 'SKIP_TESTS', defaultValue: false, description: 'Skip unit tests during build?')
    }

    stages {
        stage('Build Info') {
            steps {
                wrap([$class: 'BuildUser']) {
                    echo "Triggered by User: ${env.BUILD_USER ?: 'Automated/Webhook'}"
                    echo "User ID: ${env.BUILD_USER_ID ?: 'N/A'}"
                    echo "User Email: ${env.BUILD_USER_EMAIL ?: 'Not configured'}"
                }
            }
        }

        stage('Checkout') {
            steps {
                echo "Building branch: ${params.BRANCH_NAME} for environment: ${params.ENVIRONMENT}"
                git branch: "${params.BRANCH_NAME}", url: 'https://github.com/devendra0905/JenkinsTestRepository.git'
            }
        }

        stage('Build') {
            steps {
                script {
                    if (params.SKIP_TESTS) {
                        sh 'mvn clean package -DskipTests'
                    } else {
                        sh 'mvn clean package'
                    }
                }
            }
        }

        stage('Archive Artifact') {
            steps {
                archiveArtifacts artifacts: 'target/*.war', fingerprint: true
            }
        }

        stage('Docker Build') {
            steps {
                sh 'docker build -t jenkinsdemo-app:${BUILD_NUMBER} -t jenkinsdemo-app:latest .'
            }
        }

        stage('Docker Deploy') {
            steps {
                script {
                    def port = params.ENVIRONMENT == 'Production' ? '8087' : '8086'
                    def containerName = "jenkinsdemo-${params.ENVIRONMENT.toLowerCase()}"
                    sh """
                        docker stop ${containerName} || true
                        docker rm ${containerName} || true
                        docker run -d --name ${containerName} -p ${port}:8080 -e APP_ENV=${params.ENVIRONMENT} -e APP_PORT=${port} jenkinsdemo-app:latest
                    """
                }
            }
        }
    }

    post {
        always {
            sh '''
                # Remove dangling/unused build cache layers
                docker image prune -f

                # Keep only the latest 3 numbered jenkinsdemo-app images
                OLD_IMAGES=$(docker images --format "{{.Repository}}:{{.Tag}}" | grep "^jenkinsdemo-app:[0-9]" | sort -t: -k2 -nr | tail -n +4)
                if [ -n "$OLD_IMAGES" ]; then
                    docker rmi $OLD_IMAGES || true
                fi
            '''
        }
        success {
            echo "Build & Deploy succeeded for ${params.ENVIRONMENT}!"
        }
        failure {
            echo 'Build failed. Check console output.'
        }
    }
}
