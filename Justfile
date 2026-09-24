build:
    cp -arvf ~/dev/net.shadps4.shadPS4 ~/build/
    cd ~/build/net.shadps4.shadPS4 && flatpak-builder --force-clean --ccache --install-deps-from=flathub --repo=repo builddir net.shadps4.shadPS4.yaml

pack:
    cd ~/build/net.shadps4.shadPS4 && flatpak build-bundle repo shadPS4.flatpak net.shadps4.shadPS4 --runtime-repo=https://dl.flathub.org/repo/flathub.flatpakrepo
