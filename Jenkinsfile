pipeline {
    agent any

    stages {
        stage('Build') {
            steps {
                echo 'Building...'
                // Add your build commands here, for example:
                // sh 'make'
                // sh 'npm run build'
            }
        }
        stage('Test') {
            steps {
                echo 'Testing...'
                // Add your test commands here, for example:
                // sh 'make test'
                // sh 'npm test'
            }
        }
    }

    post {
        always {
            echo 'Pipeline completed.'
        }
    }
}