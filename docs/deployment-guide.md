# Deployment Guide

## Infrastructure

The project uses Vagrant and VirtualBox to provision two Ubuntu 22.04 machines.

| Node | Private IP | SSH Port | Role |
|---|---|---|---|
| manager-1 | 192.168.56.10 | 2222 | Swarm Manager |
| worker-1 | 192.168.56.11 | 2200 | Swarm Worker |

## Architecture

- Vagrant provisions virtual machines.
- Ansible manages Docker and Swarm.
- Docker Swarm orchestrates the Nginx service.
- Three replicas provide service availability.
- Routing Mesh publishes port 8088.

## Deployment

Run from the project root in WSL:

```bash
ansible-playbook ansible/playbooks/install-docker.yml
ansible-playbook ansible/playbooks/configure-swarm.yml
ansible-playbook ansible/playbooks/deploy-service.yml
```

## Verification

```bash
docker node ls
docker service ls
docker service ps web
./scripts/verify.sh
```

## Access

- http://192.168.56.10:8088
- http://192.168.56.11:8088
