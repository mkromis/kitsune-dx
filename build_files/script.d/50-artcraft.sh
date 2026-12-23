# Add the official ArtCraft RPM repository
curl -fsSL https://getartcraft.com/rpm/artcraft.repo -o /etc/yum.repos.d/artcraft.repo
rpm --import https://getartcraft.com/keys/artcraft.asc

# Install the latest stable ArtCraft suite
# Packages are listed explicitly to avoid pulling in -nightly variants.
dnf5 install -y \
    artcraft \
    artcraft-launcher \
    anicraft \
    cadcraft \
    craft-anything \
    deckcraft \
    designcraft \
    effectcraft \
    figcraft \
    filmcraft \
    gridcraft \
    lightcraft \
    materialcraft \
    pdfcraft \
    photocraft \
    soundcraft \
    stencilcraft \
    texturecraft \
    vectorcraft \
    wordcraft

# Remove the repo file so it doesn't stay enabled on the final image
rm -f /etc/yum.repos.d/artcraft.repo

