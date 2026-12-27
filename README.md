# opencharly-arch

Arch Linux packaging for [opencharly](https://github.com/opencharly/charly), the `charly` CLI.

## Install

The package `opencharly-git` builds charly from its newest source. It is not in the AUR, so build it from
this repository, as a normal user, not as root:

```bash
sudo pacman -Syu --needed base-devel git
git clone https://github.com/opencharly/pkg-arch.git
cd pkg-arch
makepkg -si
```

`makepkg` installs everything the package needs. It leaves out the optional packages, which `PKGBUILD` lists
with what each is for (`optdepends`). Two of them are only in the AUR. An AUR helper such as
[yay](https://github.com/Jguer/yay) installs them, for example `yay -S cloudflared-bin`:

| Package | You need it for |
|---|---|
| `cloudflared-bin` | Cloudflare tunnels |
| `gvisor-tap-vsock` | the network of `podman machine` |

To update charly, run `makepkg -si` in the same directory again: it fetches the newest source.

## Verify

```bash
charly version    # prints the version, for example 2026.361.0213
```

[opencharly.ai](https://opencharly.ai) shows what to do next.

## Versioning

The version is the date and time (UTC) of charly's newest commit when you built it: the year, the day of the
year, and the hour and minute. `charly version` and `pacman -Q opencharly-git` print the same one.
