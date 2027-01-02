FROM quay.io/fedora/fedora-toolbox:46@sha256:3cfe3973504451fabc30ff2fd02d9664d556c9bd7bd9af9b8f066ff4bd7203b1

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
