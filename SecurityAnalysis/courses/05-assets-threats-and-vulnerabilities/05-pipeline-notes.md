# CI/CD Pipeline Security

* **CI/CD Core Concepts**
  * **Continuous Integration (CI):** Frequent code merges into a central repository triggering automated builds and tests for early defect detection.
  * **Continuous Delivery (CD):** Automatically deploys tested code to staging; requires manual approval before production release.
  * **Continuous Deployment (CD):** Fully automates releases directly into production once all automated checks pass.

* **Security Value of a Hardened Pipeline**
  * Reduces human error through consistent, secure automation (whereas insecure automation scales vulnerabilities).
  * Embeds automated checks—including **DAST**, compliance checks, and infrastructure validations—before release.
  * Enables faster patching/security updates, tighter cross-team feedback loops, and smaller, lower-risk releases.

* **Common Pipeline Vulnerabilities & Mitigations**
  * **Insecure Dependencies:** Third-party libraries/plugins with known CVEs → inventory, scan, and patch regularly (e.g., Dependabot, Snyk).
  * **Misconfigured Permissions:** Overbroad access to repos and pipeline configs → enforce least privilege, **RBAC**, and **MFA**.
  * **Lack of Automated Security Testing:** Shipping undetected flaws → embed **SAST**, **SCA**, and **DAST** directly into the pipeline.
  * **Exposed Secrets:** Hardcoded API keys, passwords, or tokens → store, access, and rotate via dedicated secrets managers (e.g., HashiCorp Vault, AWS Secrets Manager).
  * **Unsecured Build Environments:** Compromised runners/servers altering builds → harden infrastructure using isolated containers or VMs.

* **Defense-in-Depth Strategy**
  * Adopt **DevSecOps**—integrate security checks from planning through deployment rather than treating them as an afterthought.
  * Combine strong access controls, automated security scanning, continuous dependency updates, and centralized secrets management across the entire pipeline.

* **Resources**
  * [DevSecOps Using GitHub Actions](https://medium.com/@rahulsharan512/devsecops-using-github-actions-building-secure-ci-cd-pipelines-5b6d59acab32)
  * [6 Steps for Success with CI/CD Security Hardening](https://spectralops.io/blog/ci-cd-security-hardening/)
  * [GitLab CI/CD Hands-On Lab: Securing Scanning](https://handbook.gitlab.com/handbook/customer-success/professional-services-engineering/education-services/gitlabcicdhandsonlab9/)
  * [Staying Current with Cloud Problem-Solving Techniques](https://www.linkedin.com/advice/1/how-can-you-stay-current-latest-problem-solving-msk5e)

  > I'm not convinced LinkedIn and Medium are long-term resources... but that's what Coursera/Google suggest, so we note it down