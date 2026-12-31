http_archive(
    name = "source",
    urls = ["https://download.libsodium.org/libsodium/releases/libsodium-1.0.23.tar.gz"],
    sha256 = "7a43b97568d3a6b6dbfe1ccef8f13a7a0a04d8ec06499c0353014d5bfe47adf4",
    strip_prefix = "libsodium-1.0.23",
    type = "tar.gz",
    sub_targets = {
        "quirks": ["test/quirks/quirks.h"],
        "sodium_version": ["test/default/sodium_version.c"],
        "codecs": ["test/default/codecs.c"],
        "codecs2": ["test/default/codecs2.c"],
        "codecs3": ["test/default/codecs3.c"],
    },
    visibility = ["//tests:"],
)

cxx_genrule(
    name = "build",
    srcs = ["build.sh"],
    cmd = """bash "$SRCDIR/build.sh" "$(location :source)" "$OUT" $(cc) $(ar) $(cppflags) $(cflags)""",
    outs = {
        "headers": ["include"],
        "static": ["lib/libsodium.a"],
        "shared": ["lib/libsodium.so.26"],
    },
)

prebuilt_cxx_library(
    name = "sodium",
    header_dirs = [":build[headers]"],
    static_lib = ":build[static]",
    static_pic_lib = ":build[static]",
    shared_lib = ":build[shared]",
    soname = "libsodium.so.26",
    visibility = ["PUBLIC"],
)
