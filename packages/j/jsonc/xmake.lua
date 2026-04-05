package("jsonc")
    set_description("Header-Only JSONC Library for modern C++")
    set_homepage("https://github.com/SculkCatalystMC/JSONC")
    set_kind("library")
    add_urls(
        "https://github.com/SculkCatalystMC/JSONC.git",
            "https://github.com/SculkCatalystMC/JSONC/archive/refs/tags/v$(version).tar.gz"
        )

    add_versions("1.4.0", "f119a771dbf04995e141f2d3941c074016278b62a0291b1b863e9a32b67a708d")

    on_install(function (package)
        os.cp("include", package:installdir())
        local configs = {}
        import("package.tools.xmake").install(package, configs)
    end)