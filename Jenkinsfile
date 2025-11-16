pipeline {
    agent any

    environment {
        DEPLOY_USER = "root"
        DEPLOY_HOST = "127.0.0.1"
        DEPLOY_PATH = "/var/www/nodeapp"
        EMAIL_RECIPIENT = "nikhilmali5633@gmail.com"
    }

    stages {

        stage('Checkout Code') {
            steps {
                echo "Checking out code..."
                git branch: 'main', url: 'https://github.com/Nrm33/jenkins-new-project.git'
            }
        }

        stage('Build App') {
            steps {
                echo "Running npm install"
                sh 'npm install'
            }
        }

        stage('Deploy to Server via SSH') {
            steps {
                sshagent (credentials: ['ssh-key-for-server']) {
                    sh '''
                        ssh -o StrictHostKeyChecking=no $DEPLOY_USER@$DEPLOY_HOST "mkdir -p /tmp/nodeapp"
                        scp -r * $DEPLOY_USER@$DEPLOY_HOST:/tmp/nodeapp/
                        ssh $DEPLOY_USER@$DEPLOY_HOST "bash /tmp/nodeapp/deploy/restart_service.sh"
                    '''
                }
            }
        }
    }

    post {
        success {
            mail to: "${EMAIL_RECIPIENT}",
                 subject: "SUCCESS: ${env.JOB_NAME} #${env.BUILD_NUMBER}",
                 body: "Build succeeded."
        }
        failure {
            mail to: "${EMAIL_RECIPIENT}",
                 subject: "FAILURE: ${env.JOB_NAME} #${env.BUILD_NUMBER}",
                 body: "Build failed."
        }
    }
}
