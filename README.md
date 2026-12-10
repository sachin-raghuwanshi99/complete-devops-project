# Complete DevOps Project – Automated CI/CD & GitOps Deployment

An end-to-end DevOps project that demonstrates how to containerize a Python application, automate Docker image builds, and deploy updates to Kubernetes using GitHub Actions and Argo CD.

The project uses **Terraform, Docker, Kubernetes, Helm, GitHub Actions, and Argo CD** to implement an automated CI/CD and GitOps workflow on a local Minikube cluster.

## Project Overview

The application is a lightweight Python Flask service that displays the current date and time.

The main objective is to automate the application delivery process:

- Containerize the Flask application using Docker.
- Manage Kubernetes deployment configuration using Helm.
- Use Terraform to manage the local infrastructure and Argo CD installation.
- Automate Docker image building and publishing through GitHub Actions.
- Use Argo CD to monitor the Git repository and synchronize Kubernetes deployments.

## Architecture & Workflow

```text
              Developer
                  |
                  | Git Push
                  v
             GitHub Repository
                  |
                  v
            GitHub Actions
                  |
          Build Docker Image
                  |
                  v
              Docker Hub
                  |
          Update Helm Image Tag
                  |
                  v
             Git Repository
                  |
                  v
                Argo CD
                  |
            GitOps Synchronization
                  |
                  v
          Kubernetes (Minikube)
                  |
                  v
           Flask Application
                  |
                  v
          Current Date & Time
```

## Tech Stack

| Technology | Purpose |
|---|---|
| Python / Flask | Application development |
| Docker | Application containerization |
| Docker Hub | Container image registry |
| Kubernetes | Container orchestration |
| Minikube | Local Kubernetes cluster |
| Helm | Kubernetes package and deployment management |
| Terraform | Infrastructure as Code |
| GitHub Actions | CI/CD automation |
| Argo CD | GitOps-based continuous delivery |
| Git / GitHub | Version control and source code management |

## Project Structure

```text
complete-devops-project/
│
├── .github/
│   └── workflows/                   # GitHub Actions workflows
│
├── complete-devops-project-time-printer/
│   ├── Chart.yaml                   # Helm chart metadata
│   ├── values.yaml                  # Deployment configuration
│   └── templates/                   # Kubernetes resource templates
│
├── terraform-configs/
│   ├── main.tf                      # Infrastructure configuration
│   ├── provider.tf                  # Terraform providers
│   ├── variables.tf                 # Input variables
│   ├── backend.tf                   # Terraform backend configuration
│   └── argocd.tf                    # Argo CD Helm installation
│
├── app.py                           # Flask application
├── Dockerfile                       # Docker image configuration
├── argocd-app.yaml                  # Argo CD Application definition
└── README.md                        # Project documentation
```

## Application

The Flask application exposes a root endpoint (`/`) that returns the current local date and time.

Run locally:

```bash
pip install flask
python app.py
```

Open:

```text
http://localhost:8080
```

## Docker – Build and Run

Build the Docker image:

```bash
docker build -t sachinn18/complete-devops-project:latest .
```

Run the container:

```bash
docker run -d -p 8080:8080 --name time-printer sachinn18/complete-devops-project:latest
```

Open `http://localhost:8080` to access the application.

## Infrastructure Setup with Terraform

Terraform is used to manage the project infrastructure and install Argo CD through the Helm provider.

Navigate to the Terraform configuration directory:

```powershell
cd terraform-configs
```

Initialize Terraform:

```powershell
terraform init
```

Review the infrastructure plan:

```powershell
terraform plan
```

Apply the configuration:

```powershell
terraform apply
```

Review the proposed changes before confirming the apply operation.

## Kubernetes & Minikube

The application is deployed to a local Kubernetes cluster managed by Minikube.

Check the cluster:

```powershell
minikube status -p complete-devops-project
```

Check Kubernetes nodes:

```powershell
kubectl get nodes
```

Check application resources:

```powershell
kubectl get pods
kubectl get services
```

## Helm Deployment

The Kubernetes application configuration is maintained as a Helm chart.

Chart location:

```text
complete-devops-project-time-printer/
```

Validate the chart:

```powershell
helm lint ./complete-devops-project-time-printer
```

Render the Kubernetes manifests:

```powershell
helm template complete-devops-project ./complete-devops-project-time-printer
```

## CI/CD with GitHub Actions

GitHub Actions automates the image build and publishing process.

The intended pipeline flow is:

1. Developer pushes code to the GitHub repository.
2. GitHub Actions starts the workflow.
3. Docker image is built.
4. The image is pushed to Docker Hub.
5. The Helm chart image tag is updated in the Git repository.
6. Argo CD detects the updated chart configuration.

### GitHub Actions Secrets

Configure these repository secrets under:

**GitHub → Repository → Settings → Secrets and variables → Actions**

| Secret | Purpose |
|---|---|
| `DOCKERHUB_USERNAME` | Docker Hub username |
| `DOCKERHUB_TOKEN` | Docker Hub access token |

Never commit credentials, access tokens, or passwords to the repository.

## Continuous Delivery with Argo CD

Argo CD implements GitOps-based continuous delivery.

The Argo CD Application configuration is maintained in:

```text
argocd-app.yaml
```

It points to:

- Repository: `https://github.com/sachin-raghuwanshi99/complete-devops-project.git`
- Branch: `HEAD`
- Helm chart path: `complete-devops-project-time-printer`
- Kubernetes namespace: `default`

Argo CD monitors the configured Git repository path and synchronizes the Kubernetes resources when the chart configuration changes.

### Access Argo CD Dashboard

Start port forwarding:

```powershell
kubectl port-forward svc/argocd-server -n argocd 8081:443
```

Open:

```text
https://localhost:8081
```

## Key DevOps Concepts Demonstrated

- **Containerization:** Packaging the application and its dependencies using Docker.
- **Infrastructure as Code:** Managing infrastructure configuration using Terraform.
- **Container Orchestration:** Deploying and managing containers using Kubernetes.
- **Package Management:** Reusing Helm charts to manage Kubernetes resources.
- **Continuous Integration:** Automating image builds and publishing with GitHub Actions.
- **Continuous Delivery:** Synchronizing application changes using Argo CD.
- **GitOps:** Using Git as the source of truth for the desired Kubernetes deployment state.

## Future Improvements

- Add application health checks and Kubernetes readiness/liveness probes.
- Integrate Prometheus and Grafana for monitoring and observability.
- Add automated testing and image vulnerability scanning.
- Introduce separate Helm values for development and production environments.

## Author

**Sachin Raghuwanshi**

GitHub: [sachin-raghuwanshi99](https://github.com/sachin-raghuwanshi99)

Project Repository: [Complete DevOps Project](https://github.com/sachin-raghuwanshi99/complete-devops-project)