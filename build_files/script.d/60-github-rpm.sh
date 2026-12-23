# Install community Craft apps not published in getartcraft.com/rpm
install_github_rpm() {
    local repo="$1"
    local pkg="$2"
    local arch
    arch="$(uname -m)"
    local release_url tag version rpm_file tmpdir

    release_url="$(curl -fsSLI -o /dev/null -w '%{url_effective}' "https://github.com/${repo}/releases/latest")"
    tag="${release_url##*/}"
    version="${tag#v}"
    rpm_file="${pkg}-${version}-linux-${arch}.rpm"

    tmpdir="$(mktemp -d)"
    curl -fsSL -o "${tmpdir}/${rpm_file}" "https://github.com/${repo}/releases/download/${tag}/${rpm_file}"
    curl -fsSL -o "${tmpdir}/SHA256SUMS.txt" "https://github.com/${repo}/releases/download/${tag}/SHA256SUMS.txt"
    (cd "${tmpdir}" && awk -v f="${rpm_file}" '$2 == f' SHA256SUMS.txt | sha256sum -c -)
    dnf5 install -y "${tmpdir}/${rpm_file}"
    rm -rf "${tmpdir}"
}

install_github_rpm "AlienTechSoftware/notecraft" "notecraft"
install_github_rpm "tangency-labs/solidcraft" "solidcraft"
