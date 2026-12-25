# Stands in for a freshly installed Ubuntu computer that you can reach over SSH.
FROM ubuntu:24.04
RUN apt-get update && apt-get install -y openssh-server python3 sudo && mkdir -p /run/sshd
RUN useradd --create-home --shell /bin/bash admin \
    && echo "admin ALL=(ALL) NOPASSWD: ALL" > /etc/sudoers.d/admin
COPY key.pub /home/admin/.ssh/authorized_keys
RUN chown -R admin:admin /home/admin/.ssh && chmod 700 /home/admin/.ssh
CMD ["/usr/sbin/sshd", "-D"]
