
# Network Design

## 1. Purpose

This document describes the network architecture of the
infrastructure automation project.

The network must support:

- Internet access for all infrastructure servers.
- SSH access from the Ansible control node to managed servers.
- Private communication between Docker Swarm nodes.
- Reliable communication between Swarm managers and workers.
- Separation between management traffic and cluster traffic.

## 2. Network Components

### 2.1 Host Machine

- Operating System: Windows 11
- Virtualization Platform: Oracle VirtualBox
- Ansible Control Node: Ubuntu on WSL2

### 2.2 Virtual Machines

The initial infrastructure contains two Ubuntu Server virtual machines.

| Node | Role | Private IP |
|---|---|---|
| manager-1 | Swarm Manager | 192.168.56.10 |
| worker-1 | Swarm Worker | 192.168.56.11 |

### 2.3 Network Interfaces

Each virtual machine will have two network interfaces:

| Interface | Network Type | Purpose |
|---|---|---|
| Adapter 1 | NAT | Internet access |
| Adapter 2 | Host-Only | Private communication between nodes |

### 2.4 Host-Only Network Configuration

- Network Address: 192.168.56.0/24
- Host IP Address: 192.168.56.1
- DHCP: Disabled
- Manager IP: 192.168.56.10
- Worker IP: 192.168.56.11

## 3. Communication Paths

### 3.1 Ansible Management Traffic

The Ansible control node runs inside Ubuntu on WSL2.

It communicates with managed virtual machines using SSH.

Protocol: TCP
Port: 22

The SSH connection path from WSL2 to the virtual machines
will be validated during infrastructure provisioning.

### 3.2 Docker Swarm Cluster Traffic

Swarm nodes communicate with each other using the
private Host-Only network.

| Port | Protocol | Purpose |
|---|---|---|
| 2377 | TCP | Swarm cluster management |
| 7946 | TCP/UDP | Node communication and discovery |
| 4789 | UDP | Overlay network traffic |

These ports must be allowed between Swarm nodes
on the private network.

### 3.3 Internet Traffic

Virtual machines use NAT to access external networks.

This connection is required for:

- Installing operating system packages.
- Installing Docker Engine.
- Downloading container images.

## 4. Security Considerations

- SSH access must use key-based authentication.
- Swarm cluster traffic must use the private network.
- Only required ports should be allowed between nodes.
- Management access must not be exposed to public networks.
- Sensitive credentials and private keys must not be committed to Git.

## 5. Design Limitations

- The initial cluster contains one manager and one worker.
- A single manager does not provide manager high availability.
- A third manager will be introduced during the reliability
  and high availability phase.
- WSL2 to Host-Only network connectivity must be validated.
- The initial network design will be reviewed during
  infrastructure provisioning.

## 6. Future Improvements

- Configure firewall rules.
- Validate SSH connectivity from the Ansible control node.
- Validate private communication between Swarm nodes.
- Test network behavior during node failures.
- Document the final network configuration.
