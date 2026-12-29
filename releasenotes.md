# JenkinsTestRepository

## Release Notes

**Date** - **29 December 2026**

**Summary**: Set up and configured Jenkins CI server on `master-ec2-instance`, resolved security and compatibility issues, and built a parameterized Maven CI pipeline for `ebdemo.war`.

Changes & Completed Tasks
- **Infrastructure & Security Remediation:**
  - Investigated 100% CPU spike triggered via CloudWatch alarm.
  - Identified and terminated cryptominer malware (`.syscache` / `.sc-node`) originating from an exposed Redis Docker container (`my-redis` on port `6379`).
  - Removed the infected container (`my-redis`) and volume (`root_redis-data`), restoring CPU idle to ~87.5% and freeing ~2.6 GB RAM.
  - Restricted port `6379` in the EC2 Security Group.
- **Jenkins Installation & Configuration:**
  - Upgraded system Java runtime to **Java 21 (Amazon Corretto)** to meet Jenkins 2.580.3 requirements.
  - Resolved port `8080` conflict with Apache `httpd` by configuring Jenkins on port **`8082`** via systemd override (`/etc/systemd/system/jenkins.service.d/override.conf`).
  - Completed initial Jenkins setup wizard, installed suggested plugins, and installed the **`build user vars`** plugin.
- **Maven Build Fix:**
  - Fixed `maven-war-plugin:2.2` incompatibility with Java 21 (`Cannot access defaults field of Properties`).
  - Updated `maven-war-plugin` to version **`3.4.0`** in `pom.xml`.
- **CI Pipeline (`Jenkinsfile`):**
  - Created a declarative Jenkins pipeline with stages: `Build Info`, `Checkout`, `Build`, and `Archive Artifact`.
  - Added build parameters:
    - `ENVIRONMENT` (`Dev`, `Staging`, `Prod`)
    - `BRANCH_NAME` (default: `master`)
    - `SKIP_TESTS` (boolean checkbox)
  - Integrated `BuildUser` wrapper to log executor name, user ID, and email address.
  - Verified clean build and artifact archival (`target/ebdemo.war`).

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
