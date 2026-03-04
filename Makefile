.PHONY = build run exec

build:
	docker build -t ubuntu-systemd-sandbox .

run:
	docker run --name ubuntu-systemd-sandbox --rm -d \
		--privileged \
		--cgroupns=host \
		-v /sys/fs/cgroup:/sys/fs/cgroup:rw \
		ubuntu-systemd-sandbox:latest

exec:
	docker exec -it ubuntu-systemd-sandbox bash
