# End-to-End Infrastructure Automation with Ansible, Docker & Docker Swarm

## Overview

This project focuses on building a reproducible, automated, and reliable infrastructure environment using Linux, Ansible, Docker, and Docker Swarm.

The goal is to automate the complete infrastructure lifecycle, from virtual machine provisioning to container deployment and failure recovery.

The project emphasizes practical implementation, infrastructure automation, orchestration, and operational reliability.

## Project Objectives

- Provision Linux servers using Vagrant and VirtualBox.
- Automate server configuration using Ansible.
- Install and configure Docker Engine.
- Build and manage container images.
- Deploy and orchestrate services using Docker Swarm.
- Implement replica management and service recovery.
- Automate end-to-end deployment workflows.
- Test infrastructure reliability and failure scenarios.
- Document architecture and operational procedures.

## Technology Stack

| Technology | Purpose |
|---|---|
| Windows 11 | Host operating system |
| VirtualBox | Virtualization |
| Vagrant | Virtual machine provisioning |
| Ubuntu Server | Managed server operating system |
| Ubuntu on WSL2 | Ansible control node |
| Ansible | Configuration management |
| Docker Engine | Container runtime |
| Docker Swarm | Container orchestration |
| Bash | Operational automation |
| Git | Version control |

## Planned Infrastructure

The initial environment consists of two Ubuntu Server virtual machines:

| Node | Role | Private IP |
|---|---|---|
| manager-1 | Swarm Manager | 192.168.56.10 |
| worker-1 | Swarm Worker | 192.168.56.11 |

The cluster will initially use one manager and one worker.

During the reliability and high availability phase, the cluster will be expanded to three managers to study quorum and manager failure tolerance.

## Project Roadmap

1. Project Design and Requirements
2. Linux and Infrastructure Foundations
3. Ansible Fundamentals
4. Advanced Ansible and Automation Design
5. Docker Fundamentals
6. Docker Storage, Networking and Security
7. Dockerfile and Application Containerization
8. Docker Compose
9. Docker Swarm Fundamentals
10. Swarm Replication and Orchestration
11. Ansible and Docker Swarm Integration
12. End-to-End Deployment Automation
13. Reliability, High Availability and Recovery
14. Final Testing, Documentation and Presentation

## Repository Structure

```text
swarm-infrastructure-automation/
├── Vagrantfile
├── ansible/
│   ├── ansible.cfg
│   ├── inventory/
│   ├── playbooks/
│   └── roles/
├── scripts/
├── docs/
│   ├── architecture.md
│   └── network-design.md
├── .gitignore
└── README.md
```

The repository structure will evolve as new project phases are implemented.

## Documentation

- [Infrastructure Architecture](docs/architecture.md)
- [Network Design](docs/network-design.md)

## Project Status

**Current Phase:** Phase 0 — Project Design and Requirements

The initial architecture, technology stack, and network design are being documented.

Infrastructure provisioning and implementation have not started yet.

## Design Principles

- Automation over repetitive manual configuration.
- Reproducible infrastructure.
- Clear separation of responsibilities.
- Security-conscious configuration.
- Incremental implementation and verification.
- Documentation of architectural decisions.
