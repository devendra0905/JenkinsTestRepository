# JenkinsTestRepository

## Release Notes

**Date** - **31 December 2026**

**Summary**: Added `JenkinsTest-AWS-Control` (`Jenkinsfile.aws-control`) for safe, parameterized AWS Auto Scaling Group (ASG) scaling and standalone EC2 start/stop automation directly from Jenkins.

Changes & Completed Tasks
- **AWS Infrastructure Control Pipeline (`Jenkinsfile.aws-control`):**
  - Added a manual, parameterized Jenkins pipeline (`JenkinsTest-AWS-Control`) to check status, scale AWS Auto Scaling Groups (ASG), and start/stop standalone EC2 instances across `ap-southeast-2` and `ap-south-1` via IAM Instance Profile (no static access keys).
  - Standardized parameter order: `TARGET_ID` → `TARGET_TYPE` (`ASG`/`EC2`) → `ACTION` (`STATUS`/`SCALE_ASG`/`START_EC2`/`STOP_EC2`) → `SCALE_DIRECTION` (`NONE`/`SCALE_UP`/`SCALE_DOWN`) → `DESIRED_CAPACITY` → `AWS_REGION` → `DRY_RUN`.
  - Added **directional scaling validation** (`SCALE_UP` requires a count greater than current `DesiredCapacity`; `SCALE_DOWN` requires a lower count).
  - Enabled `DRY_RUN` mode (default `true`), integrated `BuildUser` audit logging (`BUILD_USER`, `BUILD_USER_ID`, `BUILD_USER_EMAIL`), and added an automatic post-scale `DescribeAutoScalingGroups` verification table.
  - Implemented an **IMDSv2 self-stop guardrail** in `STOP_EC2` to query the host EC2 metadata instance ID and block accidental self-termination of the Jenkins server.

---
**Date** - **30 December 2026**

**Summary**: Split automated CI/CD and manual rollback pipelines (`JenkinsTest-Auto-CICD` and `JenkinsTest-Manual-Deploy`), added `master_stable_*` rollback tag validation, resolved production port conflict, and implemented automated Docker image cleanup.

- Added PR validation caller workflow (`.github/workflows/ci-pr-check.yaml`) referencing `CentralGitHubWorkflow/.github/workflows/central-java-docker-ci.yaml@master` for `release` → `master` pull requests.
- Automated Maven WAR packaging (`mvn clean package -DskipTests`) and Docker image build verification on GitHub-hosted runners before merging into `master`.

Changes & Completed Tasks
- **CI/CD Pipeline Restructuring (`Jenkinsfile` & `Jenkinsfile.deploy`):**
  - Split automation and manual deployments into two dedicated pipelines:
    - **`JenkinsTest-Auto-CICD`** (root `Jenkinsfile`): Automated CI/CD triggered via GitHub Webhook on push to `master`. Preserved build history, `GitHub Hook Log`, and artifact archival (`jenkinsdemo.war`).
    - **`JenkinsTest-Manual-Deploy`** (`Jenkinsfile.deploy`): Manual deployment and rollback pipeline (webhook disabled to prevent container race conditions on Staging).
  - Updated build parameters and rollback logic:
    - Kept `ENVIRONMENT` (`Staging`, `Production`), `BRANCH_NAME` (default: `master`), and `SKIP_TESTS`.
    - Added optional **`ROLLBACK_TAG`** parameter in `Jenkinsfile.deploy`: deploys from `BRANCH_NAME` when blank, or checks out a specific snapshot restricted strictly to verified **`master_stable_*`** tags.
  - Added clean UI descriptions to both Jenkins pipeline dashboards for quick identification.
- **Docker Cleanup & Troubleshooting:**
  - Resolved port conflict error (`Bind for 0.0.0.0:8087 failed: port is already allocated`) caused by a naming mismatch between legacy container `jenkinsdemo-prod` and `jenkinsdemo-production`.
  - Updated dynamic container mapping to match `ENVIRONMENT` (`Staging` → `8086` / `jenkinsdemo-staging`, `Production` → `8087` / `jenkinsdemo-production`).
  - Added a `post { always { ... } }` cleanup block to both `Jenkinsfile` and `Jenkinsfile.deploy` to run `docker image prune -f` and retain only the **latest 3 numbered `jenkinsdemo-app` images** (plus `:latest`), preventing disk buildup on EC2.
  - Verified EC2 disk utilization via `df -h` (root volume `/dev/nvme0n1p1` at **43% used / 12G free**; EFS mounted at `/mnt/efs/fs1`) and audited Docker space usage via `docker system df`.
  - Verified both pipelines succeed cleanly for **Staging (`8086`)** and **Production (`8087`)**.

---
**Date** - **29 December 2026**

**Summary**: Set up and configured Jenkins CI/CD server on `master-ec2-instance`, resolved security and compatibility issues, and built a parameterized multi-environment Docker deployment pipeline for `jenkinsdemo.war` (`jenkinsdemo-app`).

Changes & Completed Tasks
- **Infrastructure & Security Remediation:**
  - Investigated 100% CPU spike triggered via CloudWatch alarm.
  - Identified and terminated cryptominer malware (`.syscache` / `.sc-node`) originating from an exposed Redis Docker container (`my-redis` on port `6379`).
  - Removed the infected container (`my-redis`) and volume (`root_redis-data`), restoring CPU idle to ~87.5% and freeing ~2.6 GB RAM.
  - Restricted port `6379` in the EC2 Security Group and opened required app ports (`8085`, `8086`, `8087`).
- **Jenkins Installation & Configuration:**
  - Upgraded system Java runtime to **Java 21 (Amazon Corretto)** to meet Jenkins 2.580.3 requirements.
  - Resolved port `8080` conflict with Apache `httpd` by configuring Jenkins on port **`8082`** via systemd override (`/etc/systemd/system/jenkins.service.d/override.conf`).
  - Completed initial Jenkins setup wizard, installed suggested plugins, and installed the **`build user vars`** plugin.
  - Configured GitHub Webhooks for automated CI builds (`http://<your-server-host>:8082/`).
- **Application & Maven Fixes:**
  - Fixed `maven-war-plugin:2.2` incompatibility with Java 21 (`Cannot access defaults field of Properties`).
  - Updated `maven-war-plugin` to version **`3.4.0`** in `pom.xml`.
  - Fixed invalid closing XML tag in `src/main/webapp/WEB-INF/web.xml` that caused Tomcat 404 startup failure.
  - Switched base image in `Dockerfile` to `tomcat:9.0-jdk21-temurin` for compatibility with the existing `web.xml` DTD.
  - Updated `src/main/webapp/index.jsp` to dynamically read `APP_ENV` and `APP_PORT` environment variables from Docker containers.
- **Initial CI/CD Pipeline Setup (`Jenkinsfile`):**
  - Created a declarative Jenkins pipeline with stages: `Build Info`, `Checkout`, `Build`, `Archive Artifact`, `Docker Build`, and `Docker Deploy`.
  - Added initial build parameters (`ENVIRONMENT`, `BRANCH_NAME`, `SKIP_TESTS`).
  - Integrated `BuildUser` wrapper to log executor name, user ID, and email address.
  - Verified clean build, artifact archival, automated CI builds, and live multi-environment deployments.

---
**Date** - **21 December 2026**

- Initialized repository with standardized template files and documentation.
- Configured standard branches (`master`, `release`) and automated GitHub Pages deployment.
- Pre-configured centralized, reusable GitHub Actions workflows connected to `CentralGitHubWorkflow`.

---
**Date** - **02 February 2025**

- Sample Java Maven web application used for practicing Jenkins CI/CD builds.

---
For any query, please contact: [singh.devops2107@gmail.com](mailto:singh.devops2107@gmail.com)
