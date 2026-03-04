FROM ubuntu:22.04

RUN apt-get update \
  && apt-get install -y init systemd systemd-sysv dbus python3 \
  && apt-get clean

RUN mkdir -p /opt/simple-daemon

COPY simple_daemon.py /opt/simple-daemon/simple_daemon.py
COPY simple_daemon.service /etc/systemd/system/simple_daemon.service
COPY entrypoint.sh /usr/local/bin/entrypoint.sh

RUN chmod 0644 /opt/simple-daemon/simple_daemon.py \
  && chmod 0644 /etc/systemd/system/simple_daemon.service \
  && chmod +x /usr/local/bin/entrypoint.sh

VOLUME ["/sys/fs/cgroup"]
STOPSIGNAL SIGRTMIN+3

ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
