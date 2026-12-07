# Fail-Fast DevSecOps CI/CD Pipeline

An end-to-end, 100% free and open-source **Fail-Fast DevSecOps pipeline** built with **GitHub Actions**, **Gitleaks**, **Semgrep**, **Trivy**, and **Docker Hub** for a containerized **Node.js (Express)** REST API.

The pipeline enforces **shift-left security** by running fast secret and static code checks first (`secret-and-sast`), blocking container builds and registry pushes immediately if risks are detected, and scanning the built container image for `CRITICAL` vulnerabilities before publishing to Docker Hub.

---

## Architecture & Pipeline Flow

```text
  Developer (push / pull_request to main)
                     │
                     ▼
┌─────────────────────────────────────────────────────────┐
│ Job 1: secret-and-sast (Fail-Fast Gate)                 │
│  ├─ 1. Gitleaks (Git history & working tree secret scan)│
│  └─ 2. Semgrep  (SAST on Node.js & Dockerfile rules)    │
└────────────────────┬────────────────────────────────────┘
                     │ (Passes only if zero blocking findings)
                     ▼
┌─────────────────────────────────────────────────────────┐
│ Job 2: container-security-and-push                      │
│  ├─ 3. Docker Build (Multi-stage node:22-alpine)         │
│  ├─ 4. Trivy Image Scan (Fails on CRITICAL, fixed only) │
│  └─ 5. Docker Hub Push (<user>/devsecops-demo-api)      │
└─────────────────────────────────────────────────────────┘
