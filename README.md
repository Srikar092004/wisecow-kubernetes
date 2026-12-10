# Wisecow Application: Containerization and Kubernetes Deployment

A DevOps implementation of the Wisecow application as part of the AccuKnox DevOps Trainee Practical Assessment.

The project demonstrates application containerization, Kubernetes deployment, service exposure, TLS configuration, and CI/CD automation using GitHub Actions.

## Project Overview

The objective was to containerize the Wisecow application, deploy it to a Kubernetes environment, enable secure HTTPS communication, and automate the build and deployment process.

## Architecture and Technologies

- **Application:** Wisecow
- **Containerization:** Docker
- **Container Registry:** Docker Hub
- **Orchestration:** Kubernetes (Minikube)
- **Package Management:** Helm
- **Ingress:** NGINX Ingress Controller
- **TLS Management:** cert-manager
- **CI/CD:** GitHub Actions
- **Deployment Automation:** Self-hosted GitHub Actions Runner
- **Operating System:** Ubuntu (WSL2)

## Project Structure

```text
wisecow-kubernetes/
│
├── .github/
│   └── workflows/
│       └── ci-cd.yaml
│
├── k8s/
│   ├── namespace.yaml
│   ├── deployment.yaml
│   ├── service.yaml
│   ├── cluster-issuer.yaml
│   ├── certificate.yaml
│   └── ingress.yaml
│
├── Dockerfile
├── wisecow.sh
└── README.md
```

## 1. Dockerization

Created a Dockerfile to package the Wisecow application and its required dependencies into a container image.

### Implementation

- Used Debian Slim as the base image.
- Installed application dependencies, including Fortune and Cowsay utilities.
- Configured the application to run using a non-root user.
- Exposed port 4499 for application access.
- Built and tested the Docker image locally.

### Docker Hub Image

```text
srikar092004/wisecow:1.0
```

Pull the image:

```bash
docker pull srikar092004/wisecow:1.0
```

Run the container:

```bash
docker run -d -p 4499:4499 --name wisecow srikar092004/wisecow:1.0
```

## 2. Kubernetes Deployment

Deployed the containerized application to a local Kubernetes cluster using Minikube.

### Kubernetes Resources

| Resource | Purpose |
|---|---|
| Namespace | Isolates application resources |
| Deployment | Manages application replicas |
| Service | Exposes the application internally |
| Ingress | Provides external HTTP/HTTPS routing |
| ClusterIssuer | Configures certificate issuance |
| Certificate | Manages TLS certificate generation |

### Deployment Features

- Configured two application replicas.
- Implemented readiness and liveness probes.
- Defined CPU and memory requests and limits.
- Configured a non-root security context.
- Dropped unnecessary Linux capabilities.
- Used a Kubernetes ClusterIP Service to expose the application internally.

### Deployment Commands

Start Minikube:

```bash
minikube start
```

Apply Kubernetes manifests:

```bash
kubectl apply -f k8s/namespace.yaml
kubectl apply -f k8s/deployment.yaml
kubectl apply -f k8s/service.yaml
```

Verify deployment:

```bash
kubectl get pods -n wisecow
kubectl get deployments -n wisecow
kubectl get services -n wisecow
```

## 3. TLS Configuration

Implemented HTTPS communication using NGINX Ingress Controller and cert-manager.

### Implementation

- Enabled the NGINX Ingress Controller addon in Minikube.
- Installed cert-manager using Helm.
- Configured a self-signed ClusterIssuer.
- Created a TLS certificate for `wisecow.local`.
- Configured the Kubernetes Ingress resource to use the generated TLS secret.
- Enabled HTTP-to-HTTPS redirection.

### TLS Verification

Port-forward the NGINX Ingress Controller:

```bash
kubectl port-forward -n ingress-nginx service/ingress-nginx-controller 8443:443
```

Test HTTPS connectivity:

```bash
curl -k -i --resolve wisecow.local:8443:127.0.0.1 https://wisecow.local:8443
```

The application returned HTTP 200, confirming successful HTTPS routing.

**Note:** A self-signed certificate was used for local testing. The `-k` option bypasses certificate trust validation and is not recommended for production environments.

## 4. CI/CD Pipeline Using GitHub Actions

Implemented a GitHub Actions workflow to automate Docker image building, pushing, and Kubernetes deployment.

### Pipeline Workflow

**Stage 1: Build and Push Docker Image**

- Triggered automatically when changes are pushed to the repository.
- Uses a GitHub-hosted Ubuntu runner.
- Builds the Docker image.
- Authenticates with Docker Hub using GitHub Secrets.
- Pushes the image using the commit SHA and `latest` tags.

**Stage 2: Deploy to Kubernetes**

- Runs after the successful image build and push.
- Uses a self-hosted GitHub Actions runner connected to the local Minikube environment.
- Updates the Kubernetes Deployment with the newly built image.
- Verifies the deployment rollout.

### GitHub Secrets

The following repository secrets were configured:

- `DOCKERHUB_USERNAME`
- `DOCKERHUB_TOKEN`

### Pipeline Configuration

Workflow file:

```text
.github/workflows/ci-cd.yaml
```

The workflow was successfully executed, and both the Docker build-and-push and Kubernetes deployment jobs completed successfully.

**Note:** The deployment job requires the self-hosted runner and Minikube cluster to be running and connected. These were used during the practical demonstration.

## 5. Verification and Testing

The following checks were performed:

- Docker image built and pushed successfully.
- Container tested locally.
- Kubernetes deployment created with two replicas.
- Application exposed through a Kubernetes Service.
- Pod self-healing verified by deleting a running pod and observing its replacement.
- TLS certificate generated through cert-manager.
- HTTPS application access verified with an HTTP 200 response.
- GitHub Actions build and deployment workflow executed successfully.

## 6. Key Learnings

Through this implementation, I gained practical experience with:

- Docker image creation and container management.
- Kubernetes Deployments, Services, and Ingress.
- Kubernetes health probes and self-healing.
- Container security and non-root execution.
- TLS certificate management using cert-manager.
- CI/CD automation using GitHub Actions.
- Docker Hub integration.
- Troubleshooting Kubernetes deployments and networking.

## Assessment Information

**Organization:** AccuKnox

**Assessment:** DevOps Trainee Practical Assessment

**Problem Statement 1:** Containerisation and Deployment of Wisecow Application on Kubernetes.

**GitHub Repository:** https://github.com/Srikar092004/wisecow-kubernetes

