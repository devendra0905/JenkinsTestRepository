# JenkinsTestRepository

## Release Notes

**Date** - **29 December 2026**

**Summary**: Set up and configured Jenkins CI/CD server on `master-ec2-instance`, resolved security and compatibility issues, and built a parameterized multi-environment Docker deployment pipeline for `ebdemo.war` (`jenkinsdemo-app`).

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
- **CI/CD Pipeline (`Jenkinsfile`):**
  - Created a declarative Jenkins pipeline with stages: `Build Info`, `Checkout`, `Build`, `Archive Artifact`, `Docker Build`, and `Docker Deploy`.
  - Added build parameters:
    - `ENVIRONMENT` (`Staging`, `Prod`)
    - `BRANCH_NAME` (default: `master`)
    - `SKIP_TESTS` (boolean checkbox)
  - Integrated `BuildUser` wrapper to log executor name, user ID, and email address.
  - Configured dynamic port and container mapping (`Staging` → `8086` / `jenkinsdemo-staging`, `Prod` → `8087` / `jenkinsdemo-prod`).
  - Verified clean build, artifact archival (`target/ebdemo.war`), automated CI builds, and live multi-environment deployments.

---
**Date** - **21 December 2026**

- Initialized repository with standardized template files and documentation.
- Configured standard branches (`master`, `release`) and automated GitHub Pages deployment.
- Pre-configured centralized, reusable GitHub Actions workflows connected to `CentralGitHubWorkflow`.

-----
**Date** - **02 February 2025**

- Sample Java Maven web application used for practicing Jenkins CI/CD builds.

---

For any query, please contact: [singh.devops2107@gmail.com](mailto:singh.devops2107@gmail.com)
