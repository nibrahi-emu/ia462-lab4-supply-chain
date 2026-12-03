# IA 462 Lab 4 – Dependency Management & Version Control

## Project Overview

This repository demonstrates software supply-chain security using a Python Flask application, Docker, GitHub Actions, and automated vulnerability scanning. The project implements dependency pinning, container hardening, software inventory generation, and repository security controls.

## Supply-Chain Security Controls

### 1. Pinning vs. Floating Dependencies

Python dependencies are pinned to specific versions in `requirements.txt`. The `requirements.lock` file contains dependency versions and SHA-256 hashes to verify package integrity. The Docker base image is pinned to a SHA-256 digest to prevent unexpected base image changes.

### 2. GitHub Dependency Security Tools

The repository uses Dependency Graph, Dependabot alerts, Dependabot security updates, secret scanning, and push protection. Dependabot is configured to check Python dependencies, Docker images, and GitHub Actions weekly.

Branch protection requires one approving review, successful security checks, conversation resolution, and prevents administrators from bypassing these requirements.

### 3. Dependency Confusion & Supply Chain Attacks

Exact dependency versions and hash verification reduce the risk of installing unexpected or tampered packages. A controlled vulnerable pull request demonstrated how automated security controls detect insecure dependencies before they are merged into the main branch.

### 4. Securing Dependencies in GitHub Actions

GitHub Actions are referenced using full commit SHA identifiers rather than floating version tags. Workflow permissions are restricted according to the tasks performed. The Docker application also runs as the non-root user `appuser` to reduce unnecessary privileges.

### 5. Software Bill of Materials (SBOM)

Syft generates an inventory of the software components contained in the Docker image. Local SBOM snapshots are stored in the `sboms/` directory in SPDX JSON, CycloneDX JSON, and human-readable table formats.

The local scan identified 103 packages, 104 SPDX package entries, and 2,780 CycloneDX component entries.

### 6. Integrating Dependency Scanning into CI/CD

The automated security pipeline builds the Docker image, performs vulnerability scanning with Trivy, generates an SBOM with Syft, and audits Python dependencies with pip-audit.

Initial scans identified vulnerable dependencies and container components. Flask was upgraded to version 3.1.3 and Werkzeug to version 3.1.9. The Debian libzstd1 package was updated, and unnecessary vulnerable build tools were removed.

Following remediation, all four CI/CD jobs passed. Trivy reported zero vulnerabilities under the configured high and critical severity policy, which excludes unfixed vulnerabilities.

### 7. GitHub's Dependency Review Action

The Dependency Review workflow evaluates dependency changes introduced through pull requests. It fails when high-severity or critical vulnerabilities are detected and applies the configured license restrictions.

During testing, the vulnerable pull request triggered failures in Dependency Review, pip-audit, and Trivy. Branch protection prevented merging the insecure changes into main.

## Reproducing the Vulnerable Pull Request Demonstration

1. Create a separate test branch from main.
2. Change Flask and Werkzeug to version 2.0.0 in requirements.txt.
3. Regenerate requirements.lock with SHA-256 hashes.
4. Commit and publish the test branch.
5. Create a pull request targeting main.
6. Observe the failed dependency review and vulnerability scanning checks.
7. Close the pull request without merging.
8. Verify that main retains the remediated dependencies and successful security pipeline.

## Conclusion

This lab demonstrates how dependency management, container hardening, automated vulnerability detection, SBOM generation, and branch protection work together to improve software supply-chain security.
