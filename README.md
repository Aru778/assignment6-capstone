# Assignment 6 - End-to-End CI/CD Pipeline

## Project Overview

This project demonstrates an end-to-end multi-stage CI/CD pipeline using GitHub Actions and AWS services.

## Application

A Python Flask application with health-check endpoints.

## Technologies Used

- Python
- Flask
- Pytest
- Flake8
- Docker
- GitHub Actions
- Amazon ECR
- AWS CloudFormation
- AWS CodeDeploy
- Amazon DynamoDB

## Pipeline Stages

1. Linting and Unit Testing
2. Docker Image Build and Push to Amazon ECR
3. Infrastructure Provisioning using CloudFormation
4. Automated Deployment using AWS CodeDeploy

## Audit and Compliance

Deployment information is recorded in Amazon DynamoDB.

## Security

Docker images are scanned for critical vulnerabilities before deployment.
