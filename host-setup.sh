#!/usr/bin/env bash

if [ ! -f /data/rabbitmq/.erlang.cookie ]; then
    echo "Creating Erlang cookie for RabbitMQ..."
    mkdir -p /data/rabbitmq
    echo "${RABBITMQ_ERLANG_COOKIE}" > /data/rabbitmq/.erlang.cookie
    chown 991:991 /data/rabbitmq/.erlang.cookie
fi