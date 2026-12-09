# Assignment 6 – Vulnerability Troubleshooting and Remediation Runbook

## 1. Objective
This runbook describes how to identify and remediate critical vulnerabilities in Docker base images using Trivy.

## 2. Vulnerability Simulation
An older Python base image (python:3.8-slim) was selected for security testing.

Trivy was used to scan the image for critical vulnerabilities.

Command:
```bash
trivy image --severity CRITICAL --ignore-unfixed --exit-code 1 python:3.8-slim
```

The scan output was reviewed to identify reported vulnerabilities.

## 3. Remediation Procedure
1. Identify the vulnerable base image.
2. Review the vulnerability scan results.
3. Select a supported and updated base image.
4. Update the Dockerfile to use python:3.12-slim.
5. Rebuild the Docker image.
6. Run Trivy vulnerability scanning again.
7. Push the verified image to Amazon ECR.
8. Deploy the updated application through AWS CodeDeploy.
9. Verify application health using the health endpoint.

## 4. Security Controls
- Automated Trivy image scanning.
- Critical vulnerability threshold.
- Docker image versioning using Git commit SHA.
- Amazon ECR image storage.
- GitHub Actions automated pipeline.

## 5. Remediation Outcome
The production Dockerfile was restored to python:3.12-slim. The application image is rebuilt and scanned before being pushed to Amazon ECR.

## 6. Conclusion
Automated vulnerability scanning helps identify security risks in container images and ensures that remediation is included in the CI/CD process.