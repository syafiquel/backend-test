#!/bin/sh

# Substitute environment variables in the template
envsubst < /mosquitto/config/mosquitto.conf.template > /mosquitto/config/mosquitto.conf

# Start mosquitto
exec mosquitto -c /mosquitto/config/mosquitto.conf
