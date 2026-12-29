pipeline {
    agent any

    parameters {
        choice(name: 'ENVIRONMENT', choices: ['Dev', 'Staging', 'Prod'], description: 'Select target environment')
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
                    def port = params.ENVIRONMENT == 'Prod' ? '8087' : (params.ENVIRONMENT == 'Staging' ? '8086' : '8085')
                    def containerName = "jenkinsdemo-${params.ENVIRONMENT.toLowerCase()}"
                    sh """
                        docker stop ${containerName} || true
                        docker rm ${containerName} || true
                        docker run -d --name ${containerName} -p ${port}:8080 -e APP_ENV=${params.ENVIRONMENT} -e APP_PORT=${port} jenkinsdemo-app:latest
                    """
                }
            }
        }

    post {
        success {
            echo "Build & Deploy succeeded for ${params.ENVIRONMENT}! App running on port 8085."
        }
        failure {
            echo 'Build failed. Check console output.'
        }
    }
}
