FROM quay.io/fedora/fedora-toolbox:43@sha256:0cc4552b66d31705e6d5182222e99e7a8af0a3a50253f430cb6253f65630c42c

RUN <<EORUN
set -euxo pipefail

sed -i "s/enabled=1/enabled=0/" "/etc/yum.repos.d/fedora-cisco-openh264.repo"

dnf -y install --setopt=install_weak_deps=False \
	dnf-plugins-core \
	pinentry

dnf -y install --setopt=install_weak_deps=False \
    just \
    btop

EORUN
