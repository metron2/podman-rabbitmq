# High-Performance Rootless RabbitMQ with Podman Quadlet

This guide deploys a highly secure, high-throughput RabbitMQ instance using Podman Quadlet. It runs entirely in user-space (rootless), locks down the container filesystem, uses the host network stack for optimal throughput, and implements classic peer discovery for automatic clustering.

## Prerequisites

- `podman` installed
- TLS certificates available for the server (`ca_certificate.pem`, `server_certificate.pem`, `server_key.pem`).
- Sudo access (only required for initial host-level OS tuning).

## Directory Structure

Create the following directories:

```bash
mkdir -p /etc/rabbitmq /data/rabbitmq
```

Place your TLS certificates into the `/etc/rabbitmq` directory.

---

## Step 1: Host System Optimizations

To achieve maximum throughput and support high concurrency, you must optimize the host OS TCP stack and adjust file descriptor limits.

**1. Tune the TCP Stack**
Create `/etc/sysctl.d/99-rabbitmq-tcp.conf`:
```ini
net.ipv4.ip_local_port_range = 1024 65535
net.core.rmem_max = 16777216
net.core.wmem_max = 16777216
net.ipv4.tcp_rmem = 4096 87380 16777216
net.ipv4.tcp_wmem = 4096 65536 16777216
net.core.somaxconn = 8192
net.ipv4.tcp_max_syn_backlog = 8192
```
Apply the changes: `sudo sysctl -p /etc/sysctl.d/99-rabbitmq-tcp.conf`

**2. Install `tuned` and change the profile to network-throughput. Install podman. **
Run `tuned-adm profile network-throughput`.

## Step 2: Add hosts entries for cluster nodes

Populate `/etc/hosts` with entries for your cluster:
```text
192.168.1.100 node1
192.168.1.101 node2
```

## Step 3: RabbitMQ Configuration

**1. Core Configuration & TCP Tuning**

Included rabbitmq.conf will boost performance, turn on tls and has optional automatic clustering configuration. Streams stuff is there too.

**2. Enabled plugins **

Turns on the plugins I like

**3. Podman Quadlet Unit**

Install the quadlet unit file and run `systemctl reload`.

## Step 4: Start

Run `systemctl start rabbitmq` and the container will start. Logs are available in journalctl.
