package("jsonc")
    set_description("Header-Only JSONC Library for modern C++")
    set_homepage("https://github.com/SculkCatalystMC/JSONC")
    set_kind("library")
    add_urls(
        "https://github.com/SculkCatalystMC/JSONC.git",
            "https://github.com/SculkCatalystMC/JSONC/archive/refs/tags/v$(version).tar.gz"
        )

    add_versions("1.4.0", "f04b89251f1b335978a721fb2c10a66225e0c1f30aff8ab8fff15ffee6056c1c")

    on_install(function (package)
        os.cp("include", package:installdir())
        local configs = {}
        import("package.tools.xmake").install(package, configs)
    end)