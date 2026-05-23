#!/bin/bash
set -e

echo "Opening RabbitMQ ports in firewalld for all addresses..."

# AMQP over TLS
sudo firewall-cmd --permanent --zone=public --add-port=5671/tcp

# Management UI over HTTPS
sudo firewall-cmd --permanent --zone=public --add-port=15671/tcp

# Stream plugin over TLS
sudo firewall-cmd --permanent --zone=public --add-port=5551/tcp

# Prometheus Metrics
sudo firewall-cmd --permanent --zone=public --add-port=15692/tcp

# Inter-node clustering ports (EPMD and Erlang Distribution)
sudo firewall-cmd --permanent --zone=public --add-port=4369/tcp
sudo firewall-cmd --permanent --zone=public --add-port=25672/tcp

# Apply the changes
sudo firewall-cmd --reload

echo "Firewall configured successfully. All RabbitMQ ports are open to the public."