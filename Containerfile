FROM quay.io/fedora/fedora-toolbox:46@sha256:eb47bf55dd59ebf0881688abfe3512756ad4e3453a8b991291a5186f26116a13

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
