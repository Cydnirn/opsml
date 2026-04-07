# Kubernetes Deployment for OPSML Application

This directory contains Kubernetes manifests for deploying the OPSML application to Amazon EKS.

## Prerequisites

- AWS CLI configured with appropriate permissions
- kubectl installed and configured to connect to your EKS cluster
- Docker image pushed to Amazon ECR

## Deployment Steps

1. **Update Configuration**

   Before deploying, update the following files with your specific values:

   - `configmap.yaml`: Set your Athena schema name, S3 bucket, SNS topic ARN, and API Gateway URL
   - `secret.yaml`: Replace placeholder values with base64-encoded credentials
   - `deployment.yaml`: Update the ECR image URL with your AWS account ID and region

2. **Create Namespace**

   ```bash
   kubectl create namespace opsml-app
   ```

3. **Deploy Using Kustomize**

   ```bash
   kubectl apply -k .
   ```

4. **Verify Deployment**

   ```bash
   kubectl get pods -n opsml-app
   kubectl get services -n opsml-app
   ```

5. **Get Load Balancer URL**

   ```bash
   kubectl get service opsml-service -n opsml-app
   ```

   The EXTERNAL-IP field will contain the load balancer URL.

## Updating the Deployment

To update the deployment with a new image version:

```bash
kubectl set image deployment/opsml-deployment opsml=${AWS_ACCOUNT_ID}.dkr.ecr.${AWS_REGION}.amazonaws.com/opsml:new-tag -n opsml-app
```

## Scaling the Deployment

To scale the number of replicas:

```bash
kubectl scale deployment opsml-deployment --replicas=3 -n opsml-app
```
