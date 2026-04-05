package("reflection")
    set_description("Reflection for modern C++")
    set_homepage("https://github.com/SculkCatalystMC/Reflection")
    set_kind("library", { headeronly = true })
    add_urls(
        "https://github.com/SculkCatalystMC/Reflection.git",
        "https://github.com/SculkCatalystMC/Reflection/archive/refs/tags/v$(version).tar.gz"
    )

    add_deps("jsonc v1.4.0")
    add_deps("boost_pfr 2.2.0")
    add_deps("magic_enum 0.9.7")

    add_versions("1.4.0", "4a8473b098f910750d09ba943892d1348c4d7dd3ff582674a5503c71e08cbfcc")

    on_install(function (package)
        os.cp("include", package:installdir())
    end)
