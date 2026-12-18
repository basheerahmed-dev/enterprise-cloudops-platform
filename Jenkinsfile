
pipeline {
    agent any

    options {
        timestamps()
    }

    stages {

        stage('Checkout') {
            steps {
                checkout scm
            }
        }

        stage('Test') {
            steps {
                sh '''
                    docker run --rm \
                      -v "$WORKSPACE:/app" \
                      -w /app \
                      python:3.12-slim \
                      sh -c "pip install --no-cache-dir -r requirements.txt && PYTHONPATH=/app python -m pytest -q"
                '''
            }
        }

        stage('Build Docker Image') {
            steps {
                sh '''
                    docker build \
                      -f docker/Dockerfile \
                      -t cloudops-platform:${BUILD_NUMBER} .
                '''
            }
        }

        stage('Deploy Application') {
            steps {
                sh '''
                    docker rm -f cloudops-app || true

                    docker run -d \
                      --name cloudops-app \
                      --restart unless-stopped \
                      -p 5000:5000 \
                      cloudops-platform:${BUILD_NUMBER}
                '''
            }
        }

        stage('Health Check') {
            steps {
                sh '''
                    for i in $(seq 1 12); do
                        if curl -fsS http://localhost:5000/health; then
                            echo "Application is healthy!"
                            exit 0
                        fi
                        sleep 5
                    done

                    docker logs cloudops-app
                    exit 1
                '''
            }
        }
    }
}
