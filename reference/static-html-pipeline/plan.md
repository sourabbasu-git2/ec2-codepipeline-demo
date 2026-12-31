# Git-to-EC2 Deployment Learning Plan

## Goal

Build a basic project where a push to GitHub triggers AWS CodePipeline to build and deploy a simple web page to one EC2 instance. Define the AWS infrastructure with CloudFormation and execute the steps one at a time.

## Scope

- One GitHub repository and one branch.
- One sample web page and a small set of deployment scripts.
- One EC2 instance running a basic web server.
- AWS CodePipeline, CodeBuild, and CodeDeploy.
- CloudFormation for the AWS resources.
- No load balancer, autoscaling, multiple environments, or application framework in the first version.

## Step-by-step checklist

### 1. Confirm prerequisites and AWS costs

- [ ] Choose an AWS region.
- [ ] Confirm an AWS account and permissions to create CloudFormation, IAM, EC2, S3, CodePipeline, CodeBuild, CodeDeploy, and a GitHub connection.
- [ ] Choose a VPC and subnet with internet access for the EC2 instance, or decide to create the basic networking in CloudFormation.
- [ ] Set a budget or billing alert. Review the costs of the EC2 instance, build minutes, and stored artifacts.

**Checkpoint:** We know the target region, account permissions, networking choice, and cost limits before creating resources.

### 2. Create the sample application

- [x] Create a simple `index.html` page.
- [x] Add `buildspec.yml` to package the source for deployment.
- [x] Add `appspec.yml` to describe the CodeDeploy file copy and lifecycle hooks.
- [x] Add a small deployment script to restart the web server after deployment.
- [x] Keep the sample app and scripts in a clear, minimal directory structure.

**Checkpoint:** The project contains the page and deployment/build configuration needed by CodeBuild and CodeDeploy.

### 3. Set up Git and GitHub

- [ ] Initialize the project as a Git repository.
- [ ] Commit the sample application files.
- [ ] Create or select a GitHub repository and push the chosen branch.
- [ ] Verify the expected files are visible in GitHub.

**Checkpoint:** The source is in GitHub and ready to connect to AWS.

### 4. Create and review the CloudFormation template

- [x] Define parameters for the GitHub repository and branch, allowed HTTP client CIDR, and EC2 instance type.
- [x] Define the VPC, public subnet, EC2 instance, security group, and instance profile needed by CodeDeploy.
- [x] Configure the instance to install and run the CodeDeploy agent.
- [x] Define the CodeDeploy application and deployment group targeting the instance.
- [x] Define the CodeBuild project and artifact S3 bucket.
- [x] Define the CodePipeline source, build, and deploy stages.
- [x] Add IAM roles and policies for the pipeline, build, deployment, and instance.
- [x] Add outputs for the instance ID, sample site URL, connection ARN, and artifact bucket.
- [ ] Validate the template and review it before deployment.

**Checkpoint:** The template describes the complete pipeline and its deployment target, and is ready to validate.

### 5. Connect GitHub and validate the template

- [ ] Complete authorization for the CodeStar connection created by the template in the AWS console.
- [ ] Validate the CloudFormation template.
- [ ] Review the parameters and expected resources before creating the stack.

**Checkpoint:** The template validates and the GitHub connection is authorized.

### 6. Deploy the CloudFormation stack

- [ ] Create the stack with the selected parameters.
- [ ] Review the change set and confirm the resources and permissions.
- [ ] Wait for stack creation to complete.
- [ ] Check that the EC2 instance is healthy and CodeDeploy recognizes it.

**Checkpoint:** The AWS resources exist and the deployment target is ready.

### 7. Run and verify the first pipeline deployment

- [ ] Open CodePipeline and inspect the source, build, and deploy stages.
- [ ] Resolve any failed stage using its build or deployment logs.
- [ ] Confirm the deployment succeeded.
- [ ] Open the sample site URL from the CloudFormation output.

**Checkpoint:** The sample page is served from the EC2 instance through a successful pipeline run.

### 8. Test automatic deployment from Git

- [ ] Change a visible line in `index.html`.
- [ ] Commit and push the change to the connected branch.
- [ ] Confirm the push starts a new pipeline execution.
- [ ] Confirm the deployment succeeds and the updated page is visible.

**Checkpoint:** A Git push reliably builds and deploys the new version.

### 9. Practice troubleshooting and clean up

- [ ] Review the pipeline, CodeBuild, and CodeDeploy logs and identify where each type of failure appears.
- [ ] Optionally test recovery by reverting a sample change and pushing again.
- [ ] When finished, delete the CloudFormation stack.
- [ ] Verify stack resources are removed; empty and delete the artifact bucket separately if it is not empty or was configured to be retained.

**Checkpoint:** We can diagnose a basic failure and clean up the resources to avoid ongoing charges.

## Working approach

Complete one step at a time. At each checkpoint, verify the result before moving on. Keep credentials out of Git and CloudFormation templates; use the GitHub connection and IAM roles for access. Do not open SSH broadly; use Systems Manager or a narrowly restricted administrative path if instance access is needed.
