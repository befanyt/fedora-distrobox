FROM quay.io/fedora/fedora-toolbox:46@sha256:de744384db89db16d3d8e8514953331dee7a09751cc7066f2a82c82122aaff1a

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
