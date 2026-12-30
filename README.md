# JenkinsTestRepository

Sample Java Maven web application used for practicing Jenkins CI/CD builds, multi-environment Docker deployments, and automated GitHub Pages (`gh-pages`) release notes publishing.

## Environments & Port Mapping
This pipeline deploys dynamically based on the selected `ENVIRONMENT` parameter:

| Environment | Container Name | Host Port | Container Port | Access URL Pattern |
| :--- | :--- | :--- | :--- | :--- |
| **Jenkins Dashboard** | N/A (Systemd Service) | `8082` | N/A | `http://<your-server-host>:8082/` |
| **Staging** | `jenkinsdemo-staging` | `8086` | `8080` | `http://<your-server-host>:8086/` |
| **Prod** | `jenkinsdemo-prod` | `8087` | `8080` | `http://<your-server-host>:8087/` |

## Repository Structure
* `.github/` — Centralized configuration and reusable GitHub Actions workflows connected to `CentralGitHubWorkflow`. (includes `ci-pr-check.yaml` for automated Maven & Docker PR validation)
* `docs/` — Supporting documentation and command logs.
* `src/main/webapp/` — Web application source files (`index.jsp`, `WEB-INF/web.xml`).
* `Dockerfile` — Builds the Tomcat 9 container image with `jenkinsdemo.war` deployed as `ROOT.war`.
* `Jenkinsfile` — Declarative CI/CD pipeline with parameterized multi-environment Docker deployment (`Staging` on `8086`, `Prod` on `8087`).
* `Jenkinsfile.deploy` — Manual deployment and rollback pipeline using validated `master_stable_*` tags.
* `pom.xml` — Maven project configuration and build dependencies.
* `index.html` — Sample static web page used for Jenkins build and deployment demos.
* `README.md` — Repository overview and structure.
* `releasenotes.md` — Tracks updates, pipeline changes, and repository revisions over time. Release notes are automatically published to `gh-pages`.

## Pipeline Features
* Automated CI trigger via GitHub Webhooks.
* Dynamic rendering of `APP_ENV` and `APP_PORT` inside `index.jsp` using Docker environment variables.
* Parameterized builds supporting `ENVIRONMENT` (`Staging` / `Prod`), `BRANCH_NAME`, and `SKIP_TESTS`.
* Artifact archiving (`target/*.war`) and `BuildUser` logging.

## Live Release Notes
Deployed automatically via `devendra0905/CentralGitHubWorkflow`: https://devendra0905.github.io/JenkinsTestRepository/

---

For any query, please contact: [singh.devops2107@gmail.com](mailto:singh.devops2107@gmail.com)
