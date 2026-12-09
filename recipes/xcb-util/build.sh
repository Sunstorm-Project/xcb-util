PKG_CODE="SSTxcbu"
VERSION="0.4.1"
URL="https://xorg.freedesktop.org/archive/individual/lib/xcb-util-0.4.1.tar.xz"
SHA256="5abe3bbbd8e54f0fa3ec945291b7e8fa8cfd3cccc43718f8758430f94126e512"

build_xcb_util() {
    banner "Building: xcb-util ${VERSION}"
    local staging_destination="${STAGING}/xcb-util"
    rm -rf "$staging_destination" "${WORK}/xcb-util-${VERSION}"

    ensure_deps xcb-util

    download "${URL}" "${SOURCES}/xcb-util-${VERSION}.tar.xz"
    verify_sha256 "${SOURCES}/xcb-util-${VERSION}.tar.xz" "${SHA256}"
    cd "$WORK" && tar xf "${SOURCES}/xcb-util-${VERSION}.tar.xz"

    std_cross_build xcb-util "${WORK}/xcb-util-${VERSION}" "$staging_destination" \
        --disable-static \
        XORG_MACROS_CFLAGS=" " \
        XORG_MACROS_LIBS=" "

    # Stage for downstream
    cp -rP "${staging_destination}${PREFIX}/lib"/libxcb-util.* "${SYSROOT}${PREFIX}/lib/" 2>/dev/null || true
    cp -r  "${staging_destination}${PREFIX}/include"/* "${SYSROOT}${PREFIX}/include/" 2>/dev/null || true
    mkdir -p "${SYSROOT}${PREFIX}/lib/pkgconfig"
    cp "${staging_destination}${PREFIX}/lib/pkgconfig"/xcb-util.pc \
        "${SYSROOT}${PREFIX}/lib/pkgconfig/" 2>/dev/null || true

    pkg_staging "${PKG_CODE}" "${VERSION}" "${staging_destination}" "${PACKAGES_DIR}/xcb-util"
}
