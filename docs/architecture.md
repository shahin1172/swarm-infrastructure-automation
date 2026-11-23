# Infrastructure Architecture

## 1. Project Overview

This project aims to build an automated infrastructure using Linux, Ansible, Docker, and Docker Swarm.

The infrastructure will be provisioned, configured, and managed through automation instead of manual server configuration.

The project focuses on:

- Infrastructure provisioning.
- Configuration management.
- Containerization.
- Container orchestration.
- End-to-end deployment automation.
- Reliability and failure recovery.

The primary goal is to build a practical, reproducible, and maintainable infrastructure environment.

## 2. Main Technologies

| Technology | Responsibility |
|---|---|
| Windows 11 | Host operating system |
| Oracle VirtualBox | Virtual machine management |
| Vagrant | VM provisioning |
| Ubuntu Server | Server operating system |
| Ubuntu on WSL2 | Ansible control node |
| Ansible | Configuration management and automation |
| Docker Engine | Container runtime |
| Docker Swarm | Container orchestration |
| Bash | Automation scripts |
| Git | Version control |

## 3. Infrastructure Architecture

The infrastructure consists of a Windows host, an Ansible control node, and multiple Ubuntu Server virtual machines.

### 3.1 Host Machine

The host machine runs Windows 11 and provides the resources required to run the virtual infrastructure.

Responsibilities:

- Run VirtualBox.
- Manage virtual machines.
- Provide networking for virtual machines.
- Run Ubuntu through WSL2.

### 3.2 Ansible Control Node

Ubuntu on WSL2 will act as the Ansible control node.

Responsibilities:

- Manage remote Linux servers.
- Execute Ansible playbooks.
- Configure infrastructure services.
- Automate Docker installation and configuration.
- Manage Docker Swarm deployment.

### 3.3 Managed Servers

The initial environment contains two Ubuntu Server virtual machines.

| Node | Role | Private IP |
|---|---|---|
| manager-1 | Swarm Manager | 192.168.56.10 |
| worker-1 | Swarm Worker | 192.168.56.11 |

These addresses are planned values and must be configured and verified during provisioning.

### 3.4 Network Architecture

Each virtual machine will use two network interfaces:

| Interface | Network Type | Responsibility |
|---|---|---|
| Adapter 1 | NAT | Internet access |
| Adapter 2 | Host-Only | Private node-to-node communication |

The Host-Only network will be used for Docker Swarm cluster communication.

The detailed network configuration is documented in:

`docs/network-design.md`

## 4. Automation Architecture

The project will use multiple tools, each with a clearly defined responsibility.

### 4.1 Vagrant

Vagrant will automate virtual machine provisioning.

Responsibilities:

- Define virtual machines.
- Configure CPU and memory resources.
- Configure network interfaces.
- Start and manage virtual machines.

### 4.2 Ansible

Ansible will automate server configuration.

Responsibilities:

- Configure Linux servers.
- Manage users and SSH access.
- Install and configure Docker Engine.
- Initialize the Swarm manager.
- Join worker nodes to the cluster.
- Deploy and manage Swarm services.

### 4.3 Docker Engine

Docker Engine will provide the container runtime on each managed server.

Responsibilities:

- Build and run container images.
- Manage containers, networks, and volumes.
- Provide the runtime required by Docker Swarm.

### 4.4 Docker Swarm

Docker Swarm will orchestrate containers across multiple servers.

Responsibilities:

- Manage cluster membership.
- Schedule container tasks.
- Maintain the desired number of replicas.
- Provide service discovery and load balancing.
- Support rolling updates and rollback.
- Recover services after container failures.

### 4.5 Bash

Bash scripts will automate repeatable operational tasks.

Responsibilities:

- Provide command-line automation.
- Execute deployment workflows.
- Run validation and testing commands.
- Simplify common infrastructure operations.

## 5. End-to-End Deployment Workflow

The intended deployment workflow is:

1. Provision virtual machines using Vagrant.
2. Configure Linux servers using Ansible.
3. Install and configure Docker Engine.
4. Initialize the Docker Swarm cluster.
5. Join worker nodes to the cluster.
6. Build container images.
7. Push images to a container registry.
8. Deploy services to Docker Swarm.
9. Verify service health and availability.
10. Test scaling, updates, and failure recovery.

The workflow will eventually be automated through a central execution process.

## 6. Reliability and High Availability

The initial cluster will contain one manager and one worker.

This configuration is suitable for learning basic orchestration but does not provide manager high availability.

During the reliability phase, the cluster will be expanded to three managers.

The project will investigate:

- Manager quorum.
- Manager failure behavior.
- Worker failure recovery.
- Container rescheduling.
- Service replica recovery.
- Backup and restore procedures.
- Infrastructure availability limitations.

## 7. Project Scope and Constraints

The current project focuses exclusively on infrastructure engineering and automation.

Application development is outside the initial project scope.

The infrastructure will be built incrementally, with each phase validated before moving to the next phase.

Important constraints:

- Infrastructure must be reproducible.
- Configuration must be automated wherever practical.
- Secrets and private keys must not be committed to Git.
- Network communication must follow the documented architecture.
- Each major implementation must include verification.
- Architectural decisions and limitations must be documented.

## 8. Project Documentation

The project documentation will include:

- `README.md`: Project introduction and usage instructions.
- `docs/architecture.md`: Overall infrastructure architecture.
- `docs/network-design.md`: Network topology and communication design.

Additional documentation will be added as the project develops.

## 9. Expected Final Outcome

At completion, the project should provide:

- A reproducible multi-server Linux environment.
- Automated infrastructure provisioning.
- Reusable Ansible roles and playbooks.
- Docker-based containerization.
- A functioning Docker Swarm cluster.
- Automated image distribution and deployment.
- End-to-end deployment automation.
- Reliability and failure-recovery tests.
- Technical documentation and a demonstrable portfolio project.
