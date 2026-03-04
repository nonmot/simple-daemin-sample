#!/bin/bash
set -e

# Enable the simple_daemon service
systemctl enable simple_daemon.service

# Start the init system
exec /sbin/init
