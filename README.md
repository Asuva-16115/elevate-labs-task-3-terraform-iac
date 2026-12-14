# Terraform-Based Docker Infrastructure Provisioning

## 1. Project Overview

This project demonstrates Infrastructure as Code (IaC) using Terraform to provision and manage a Docker container locally.

The project uses Terraform to pull an Nginx Docker image, create a container, expose the web server through a local port, and manage the infrastructure lifecycle.

**Objective:** Automate Docker container provisioning using Terraform instead of manually creating containers.

## 2. Technologies Used

- **Terraform:** Infrastructure provisioning and lifecycle management.
- **Docker:** Containerization platform.
- **Nginx:** Web server application.
- **HCL:** HashiCorp Configuration Language.
- **PowerShell:** Command-line execution environment.
- **VS Code:** Development environment.

## 3. Architecture

The following diagram illustrates how Terraform provisions and manages the Docker-based Nginx web server.

```mermaid
flowchart TD
    A["Terraform Configuration"]
    B["Terraform CLI"]
    C["Docker Provider"]
    D["Docker Engine - Docker Desktop"]
    E["Pull Nginx Image - nginx:alpine"]
    F["Create Docker Container"]
    G["Port Mapping - 8080 to 80"]
    H["Nginx Web Server"]
    I["Browser Access - localhost:8080"]

    A --> B
    B --> C
    C --> D
    D --> E
    E --> F
    F --> G
    G --> H
    H --> I
```

### Infrastructure Management

Terraform manages the infrastructure lifecycle through:

- **Plan:** Preview infrastructure changes.
- **Apply:** Provision the Docker image and container.
- **State:** Track managed infrastructure resources.
- **Destroy:** Remove provisioned infrastructure.

## 4. Project Structure

```text
task-3/
│
├── main.tf
├── variables.tf
├── outputs.tf
├── versions.tf
├── .gitignore
├── .terraform.lock.hcl
├── README.md
│
├── screenshots/
│   ├── 01-Terraform-Project-Structure.png
│   ├── 02-Terraform-Plan.png
│   ├── 03-Docker-Container-Running.png
│   ├── 04-Nginx-Application-Running.png
│   ├── 05-Terraform-State-Management.png
│   └── 06-Terraform-Destroy-Success.png
│
└── execution-logs/
    ├── terraform-plan.txt
    ├── terraform-outputs.txt
    ├── terraform-state-list.txt
    └── container-state-details.txt
```

## 5. Implementation Details

### Terraform Configuration

- `versions.tf` — Defines Terraform version requirements and the Docker provider.
- `main.tf` — Pulls the Nginx image and provisions the Docker container.
- `variables.tf` — Defines configurable container parameters.
- `outputs.tf` — Displays container information and application URL.
- `.gitignore` — Prevents sensitive and unnecessary local Terraform files from being committed.

### Container Configuration

| Parameter | Value |
|---|---|
| Container Name | terraform-iac-container |
| Docker Image | nginx:alpine |
| Internal Port | 80 |
| External Port | 8080 |
| Restart Policy | unless-stopped |
| Management | Terraform |

## 6. Execution Workflow

### Step 1: Initialize Terraform

```powershell
terraform init
```

Downloads the required provider plugins and initializes the working directory.

### Step 2: Format Configuration

```powershell
terraform fmt
```

Formats Terraform configuration files consistently.

### Step 3: Validate Configuration

```powershell
terraform validate
```

Checks the Terraform configuration for errors.

### Step 4: Generate Execution Plan

```powershell
terraform plan
```

Previews the infrastructure changes before deployment.

### Step 5: Provision Infrastructure

```powershell
terraform apply
```

Creates the Docker image and container.

### Step 6: Verify Container

```powershell
docker ps
```

Checks whether the provisioned container is running.

### Step 7: Verify Application

Open the following address in a browser:

http://localhost:8080

The Nginx welcome page confirms that the application is accessible.

### Step 8: Inspect Terraform State

```powershell
terraform state list
```

Lists resources managed by Terraform.

```powershell
terraform output
```

Displays the configured deployment outputs.

### Step 9: Destroy Infrastructure

```powershell
terraform destroy
```

Removes the infrastructure provisioned by Terraform.

## 7. Execution Results

The following results were verified during implementation:

- Terraform configuration validation completed successfully.
- Terraform execution plan identified two resources for creation.
- Docker image was successfully pulled.
- Nginx container was successfully provisioned.
- Container was accessible through `http://localhost:8080`.
- HTTP response returned status code `200 OK`.
- Terraform state and outputs were inspected.
- Terraform destroy completed successfully.

## 8. Screenshots and Evidence

The `screenshots/` directory contains visual evidence of:

1. Terraform project structure and configuration.
2. Terraform execution plan.
3. Running Docker container.
4. Accessible Nginx web application.
5. Terraform state management.
6. Successful infrastructure destruction.

The `execution-logs/` directory contains saved Terraform plan, outputs, state list, and container state details.

## 9. Infrastructure Cleanup

To remove the provisioned infrastructure:

```powershell
terraform destroy
```

Confirm the operation when prompted.

Terraform state files and local provider working directories are excluded from version control.

## 10. Key Learnings

- Understanding Infrastructure as Code concepts.
- Configuring Terraform providers and resources.
- Managing Docker infrastructure through Terraform.
- Using variables and outputs for reusable configuration.
- Understanding Terraform initialization, planning, applying, and destroying.
- Inspecting Terraform state and resource attributes.
- Validating application availability after deployment.

## 11. Conclusion

This project demonstrates how Terraform can automate Docker infrastructure provisioning through a declarative configuration.

It provides practical experience with Infrastructure as Code, container management, resource lifecycle operations, and infrastructure state tracking.

---

**Project:** DevOps Internship — Task 3  
**Focus:** Infrastructure as Code using Terraform and Docker