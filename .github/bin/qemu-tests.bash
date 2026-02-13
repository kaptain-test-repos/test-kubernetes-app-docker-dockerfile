#!/usr/bin/env bash

ls /proc/sys/fs/binfmt_misc/qemu-*

sudo apt-get install -y qemu-user-static

podman build --platform linux/arm64 .

#ls /proc/sys/fs/binfmt_misc/qemu-*

#sudo podman run --rm --privileged docker.io/multiarch/qemu-user-static --reset -p yes

#ls /proc/sys/fs/binfmt_misc/qemu-*
