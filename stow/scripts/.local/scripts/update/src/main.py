import os
import shutil
import subprocess
from pathlib import Path


def read_release() -> str:
    try:
        with open("/etc/release", encoding="utf-8", errors="ignore") as f:
            return f.read()
    except OSError:
        return ""


def main():
    super_user = None

    if shutil.which("sudo"):
        super_user = "sudo"
    elif shutil.which("doas"):
        super_user = "doas"

    if shutil.which("flatpak"):
        subprocess.run(["flatpak", "update"], check=False)

    if super_user is not None:
        # distro package managers...

        if shutil.which("pacman"): # Arch
            subprocess.run([super_user, "pacman", "-Syu"], check=False)
        elif shutil.which("apk"): # Alpine
            subprocess.run([super_user, "apk", "update"], check=False)
            subprocess.run([super_user, "apk", "upgrade"], check=False)
        elif shutil.which("apt"): # Debian
            subprocess.run([super_user, "apt", "update"], check=False)
            subprocess.run([super_user, "apt", "upgrade"], check=False)
        elif shutil.which("dnf"): # Redhat
            subprocess.run([super_user, "dnf", "update"], check=False)
        elif shutil.which("pkg"): # FreeBSD, Solaris
            is_openindiana = (os.path.exists("/etc/openindiana") or "OpenIndiana" in read_release())
            subprocess.run([super_user, "pkg", "update"], check=False)
            
            if not is_openindiana:
                subprocess.run([super_user, "pkg", "upgrade"], check=False)


    if shutil.which("nix"): # NixPackages
        nix_root_profile = Path("/nix/var/nix/profiles/per-user/", os.environ.get("USER", ""), "profile")
        nix_home_profile = Path(os.environ.get("HOME", ""), ".local/state/nix/profiles/profile")

        if super_user is not None and os.path.exists("/etc/nixos/flake.nix"):
            subprocess.run([super_user, "nixos-rebuild", "switch", "--flake", "/etc/nixos"], check=False)
        elif os.path.exists(nix_home_profile.exists()) or nix_root_profile.exists():
            subprocess.run(["nix", "profile", "upgrade", "--all"], check=False)
    elif shutil.which("nix-env") and os.path.exists(os.path.expanduser("~/.nix-profile")):
        subprocess.run(["nix-env", "-u", "*"], check=False) 


if "__main__" == __name__:
    main()
