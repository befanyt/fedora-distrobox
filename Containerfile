FROM quay.io/fedora/fedora-toolbox:46@sha256:35d54f6166d4913f1759bb4209637859fcb9f1d2d409589001192b4af6476411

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
