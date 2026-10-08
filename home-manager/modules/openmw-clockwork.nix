{ pkgs ? import <nixpkgs> {} }:

let
  luauSrc = pkgs.fetchFromGitHub {
    owner = "luau-lang";
    repo = "luau";
    rev = "b18032e8926f4d1b539c1e9374fc4e20d4b12207";
    hash = "sha256-sawI61EW2pvcGYZzRdRc/wW4FX7nxPkOy+Y8Iv+VQXI="; # Temporary hash, replace if needed or let Nix tell you the right one
  };
  bulletSrc = pkgs.fetchFromGitHub {
    owner = "bulletphysics";
    repo = "bullet3";
    rev = "63c4d67e337017f9d8b298c900e9aabdb69296e7";
    hash = "sha256-XHDMM7b/RjCO+HkkAA9lFlFeL2cYULbk7I1pQb5CATk="; # Replace if hash mismatch occurs
  };
  osgSrc = pkgs.fetchFromGitHub {
    owner = "OpenMW";
    repo = "osg";
    rev = "8aa8d91747ff414ab0de19aae1e0dbd739acea2c";
    hash = "sha256-kdUKMNo61TqBuXufasuuExa3In+UUGGeTuEWfzfjxoQ="; # Replace if mismatch occurs
  };
  recastnavigationSrc = pkgs.fetchFromGitHub {
    owner = "OpenMW";
    repo = "recastnavigation";
    rev = "03259f3287ff8330f0d66fcd98d022edddffaa97";
    hash = "sha256-TMA5hqQ/fQFCyPgeN8b9eqfW1naFkwe65EPUj6v4e4s=";
  };
  vmaSrc = pkgs.fetchFromGitHub {
    owner = "GPUOpen-LibrariesAndSDKs";
    repo = "VulkanMemoryAllocator";
    rev = "v3.4.0";
    hash = "sha256-LBZJcom7G7maF9wpUVeVEJQAJwGy6365INk3VD0/0PM=";
  };
in
pkgs.stdenv.mkDerivation {
  pname = "openmw-clockwork";
  version = "clockwork-alpha";

  src = pkgs.fetchFromGitLab {
    owner = "OursCodeur";
    repo = "openmw";
    rev = "b92ae7cf3260aeeef285677cd7c12e04c49deb3c";
    fetchSubmodules = true;
    hash = "sha256-CAxLTm2M2b3a92N5RooCqWHttN1VWDg3a5fBKiiA7WA=";
  };

  nativeBuildInputs = with pkgs; [
    cmake
    ninja
    git
    python3
    qt6.wrapQtAppsHook
  ];

  buildInputs = with pkgs; [
    boost
    ffmpeg
    icu
    lz4
    mygui
    openal
    qt6.qtbase
    qt6.qtsvg
    qt6.qttools
    SDL2
    sqlite
    unshield
    yaml-cpp
    zlib
    collada-dom
    freetype
    libjpeg
    libpng
    libglvnd
    xorg.libXt
    vulkan-loader
    glslang
    vulkan-headers
  ];

  cmakeFlags = [
    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
    "-DOPENMW_USE_SYSTEM_BULLET=OFF"
    "-DOPENMW_USE_SYSTEM_OSG=OFF"
    "-DOSG_STATIC=ON"
    "-DOPENMW_USE_VULKAN=ON"
    "-DOPENMW_USE_SYSTEM_GLSLANG=ON"
    "-DOPENMW_USE_SYSTEM_VULKAN_HEADERS=ON"
    "-DOPENMW_USE_SYSTEM_VMA=OFF"
    "-DBUILD_OPENCS=OFF"
    "-DFETCHCONTENT_SOURCE_DIR_LUAU=${luauSrc}"
    "-DFETCHCONTENT_SOURCE_DIR_BULLET=${bulletSrc}"
    "-DFETCHCONTENT_SOURCE_DIR_OSG=${osgSrc}"
    "-DFETCHCONTENT_SOURCE_DIR_RECASTNAVIGATION=${recastnavigationSrc}"
    "-DFETCHCONTENT_SOURCE_DIR_VULKANMEMORYALLOCATOR=${vmaSrc}"
    "-DFETCHCONTENT_SOURCE_DIR_VulkanMemoryAllocator=${vmaSrc}"
    "-DFETCHCONTENT_SOURCE_DIR_vma=${vmaSrc}"
  ];

  meta = with pkgs.lib; {
    description = "Custom OpenMW build configuration from OursCodeur/openmw clockwork-alpha";
    license = licenses.gpl3Plus;
    platforms = platforms.linux;
  };
}