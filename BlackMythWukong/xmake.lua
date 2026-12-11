add_rules("mode.debug", "mode.release")

add_requires("imgui 1.92.9", {configs = {win32 = true, dx11 = true, dx12 = true}})
add_requires("minhook 1.3.4")
add_requires("nlohmann_json 3.12.0")

target("BlackMythWukong")
    set_kind("shared")
    set_arch("x64")
    add_files("src/**.cpp")
    set_targetdir(path.join(os.projectdir(), "build", "$(mode)"))
    set_extension(".asi")               -- 设置后缀名为 .asi
    add_packages("imgui", "minhook", "nlohmann_json")
    set_languages("cxx20")
    add_defines("WIN32_LEAN_AND_MEAN", "NOMINMAX", "UNICODE", "_UNICODE")
    add_cxxflags("/utf-8", "/EHsc", {tools = "cl"})
    -- [gloss-d3dm] _xgetbv in midhook.cpp needs the XSAVE feature; GCC/MinGW
    -- does not enable it by default. Tool names differ per toolchain ("mingw"
    -- for the mingw-w64 toolchain, "gcc"/"clang" elsewhere).
    add_cxxflags("-mxsave", {tools = {"gcc", "mingw", "clang"}})
    add_syslinks("d3d11", "d3d12", "dxgi", "dxguid", "d3dcompiler", "user32", "gdi32", "imm32", "dwmapi", "winhttp", "shell32")
    -- [gloss-d3dm] An asi is loaded by the game process at runtime, so it must not
    -- depend on the MinGW runtime DLLs (libgcc/libstdc++/libwinpthread), which are
    -- absent from a Wine bottle; otherwise LoadLibrary fails with error 126.
    -- Static linking keeps the import table to system DLLs only, like the MSVC build.
    -- Note: for a shared library the link flags must go through add_shflags, not
    -- add_ldflags (xmake ignores ldflags when linking a .dll/.asi).
    add_shflags("-static", {force = true})

includes("validation")
