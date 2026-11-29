#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/.."

ANSIBLE_CONFIG=ansible/ansible.cfg ansible-playbook ansible/playbooks/install-docker.yml
ANSIBLE_CONFIG=ansible/ansible.cfg ansible-playbook ansible/playbooks/configure-swarm.yml
ANSIBLE_CONFIG=ansible/ansible.cfg ansible-playbook ansible/playbooks/deploy-service.yml
