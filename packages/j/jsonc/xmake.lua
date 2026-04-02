package("jsonc")
    set_description("Header-Only JSONC Library for modern C++")
    set_homepage("https://github.com/SculkCatalystMC/JSONC")
    set_kind("library")
    add_urls(
        "https://github.com/SculkCatalystMC/JSONC.git",
            "https://github.com/SculkCatalystMC/JSONC/archive/refs/tags/v$(version).tar.gz"
        )

    add_versions("1.4.0", "2bdaad75723fc58a728f4b15dc6a32ad454cb2f0da63203452224c18576d2128")

    on_install(function (package)
        os.cp("include", package:installdir())
        local configs = {}
        import("package.tools.xmake").install(package, configs)
    end)