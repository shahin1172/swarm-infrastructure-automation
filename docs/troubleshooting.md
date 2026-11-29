# Troubleshooting Guide

## 1. Vagrant

Check virtual machine status:

```bash
vagrant status
```

## 2. SSH

Connect to Manager:

```bash
ssh -i ~/.ssh/manager_key -p 2222 vagrant@127.0.0.1
```

Connect to Worker:

```bash
ssh -i ~/.ssh/worker_key -p 2200 vagrant@127.0.0.1
```

## 3. Docker

Check Docker service:

```bash
sudo systemctl status docker
```

## 4. Swarm

Check nodes and services:

```bash
sudo docker node ls
sudo docker service ls
sudo docker service ps web
```

## 5. Network Ports

- TCP 2377: Cluster management
- TCP/UDP 7946: Node communication
- UDP 4789: Overlay network traffic

## 6. HTTP Connectivity

```bash
curl http://192.168.56.10:8088
curl http://192.168.56.11:8088
```
