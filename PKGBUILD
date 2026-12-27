# Maintainer: Andreas Trawoeger <atrawog@opencharly.ai>
pkgname=opencharly-git
pkgver=2026.266.1710
pkgrel=1
pkgdesc="OpenCharly CLI: compose, build, deploy, and evaluate boxes from configurable candies"
arch=('x86_64')
url="https://github.com/opencharly/charly"
license=('MIT')
install=opencharly-git.install
# Every tool of Arch's own repositories that charly runs is a dependency, so that everything works right
# after the installation. What only some hosts need, or only the AUR has, is optional.
depends=(
    'podman'
    'gocryptfs'
    'fuse3'
    'openssh'
    'util-linux'
    'skopeo'
    'qemu-full'
    'qemu-img'
    'virtiofsd'
    'libvirt'
    'tailscale'
    'libarchive'
    'iproute2'
    'tmux'
    # podman without root: storage and network. podman itself has them as optional.
    'fuse-overlayfs'
    'slirp4netns'
    # containerd, driven through nerdctl
    'nerdctl'
    'cni-plugins'
    'rootlesskit'
    'buildkit'
    # virtual machines from cloud images: the first-boot disk, UEFI, the network and the TPM
    'libisoburn'
    'cdrtools'
    'edk2-ovmf'
    'dnsmasq'
    'swtpm'
    # secrets: GnuPG and its prompt
    'gnupg'
    'pinentry'
)
optdepends=(
    'docker: another container engine, in place of podman'
    'cloudflared-bin: Cloudflare tunnels (AUR)'
    'gvisor-tap-vsock: the network of podman machine (AUR)'
    'nvidia-utils: NVIDIA GPUs'
    'kubectl: Kubernetes'
    'android-tools: Android devices, through adb'
    'libsecret: secret-tool, and the passphrase of pinentry-qt from the Secret Service'
    'dmidecode: read the SMBIOS data of a virtual machine from inside it'
    'openbsd-netcat: the console of a virtual machine on another host, over ssh'
)
makedepends=(
    'go'
    'git'
)
provides=('charly')
# The published `charly` package owns the same /usr/bin/charly, so pacman has to replace it.
conflicts=('charly')
replaces=('charly')
# The version is the date of charly's newest commit, computed by charly's own scripts/calver.sh, and the
# binary reports the same one.
source=("${pkgname}::git+https://github.com/opencharly/charly.git")
sha256sums=('SKIP')

pkgver() {
    cd "${pkgname}"
    bash scripts/calver.sh
}

# One pure Go binary carries charly and its built-in plugins, built with the flags of charly's own
# release (.github/workflows/release-binary.yml there).
build() {
    cd "${pkgname}/charly"
    export GOPATH="${srcdir}/gopath" GOFLAGS=-modcacherw
    GOWORK=off CGO_ENABLED=0 go build -buildvcs=false -trimpath \
        -ldflags "-s -w -X main.BuildCalVer=${pkgver}" -o "${srcdir}/charly" .
}

package() {
    install -Dm755 charly "${pkgdir}/usr/bin/charly"
    install -Dm644 "${pkgname}/LICENSE" "${pkgdir}/usr/share/licenses/${pkgname}/LICENSE"
}
