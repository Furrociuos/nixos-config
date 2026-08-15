{
  fetchFromGitHub,
  gdk-pixbuf,
  glib,
  gobject-introspection,
  gst_all_1,
  gtk4,
  hicolor-icon-theme,
  icoextract,
  lib,
  libadwaita,
  libgudev,
  libmanette,
  gamemode,
  lsfg-vk,
  mangohud,
  meson,
  ninja,
  nix-update-script,
  python3Packages,
  umu-launcher,
  wrapGAppsHook4,
  xdg-utils,
}:
python3Packages.buildPythonApplication (finalAttrs: {
  pname = "faugus-launcher";
  version = "2.0.2";
  pyproject = false;

  src = fetchFromGitHub {
    owner = "Faugus";
    repo = "faugus-launcher";
    tag = finalAttrs.version;
    hash = "sha256-0knobTbMLOkRIGze+gHaee2Duq4ClMapTCzICX35A8s=";
  };

  nativeBuildInputs = [
    gobject-introspection
    meson
    ninja
    wrapGAppsHook4
  ];

  # 2.0.x moved to GTK4/libadwaita/libmanette (from GTK3 + PyGame). libgudev
  # provides the GUdev-1.0 typelib libmanette needs for gamepad detection.
  buildInputs = [
    gdk-pixbuf
    glib
    gst_all_1.gst-plugins-base  # provides playbin3 + ogg/vorbis, needed by Gtk.MediaFile for the notification sound
    gst_all_1.gstreamer
    gtk4
    hicolor-icon-theme
    libadwaita
    libgudev
    libmanette
  ];

  dependencies = with python3Packages; [
    dbus-python  # StatusNotifierItem tray implementation
    icoextract
    pillow
    psutil
    pygobject3
    requests
    vdf
  ];

  postPatch = ''
    substituteInPlace faugus-launcher \
      --replace-fail "/usr/bin/python3" "${python3Packages.python.interpreter}"
    substituteInPlace faugus/path_manager.py \
      --replace-fail "PathManager.user_data('faugus-launcher/umu-run')" "'${lib.getExe umu-launcher}'" \
      --replace-fail "/usr/lib/extensions/vulkan/lsfgvk/lib/liblsfg-vk.so" "${lsfg-vk}/lib/liblsfg-vk.so" \
      --replace-fail "/usr/lib/liblsfg-vk.so" "${lsfg-vk}/lib/liblsfg-vk.so"
  '';

  dontWrapGApps = true;
  preFixup = ''
    makeWrapperArgs+=(
      "''${gappsWrapperArgs[@]}"
      --suffix PYTHONPATH : "$out/${python3Packages.python.sitePackages}:$PYTHONPATH"
      --suffix PATH : "${
        lib.makeBinPath [
          gamemode
          icoextract
          mangohud
          xdg-utils
        ]
      }"
    )
    wrapProgram $out/bin/faugus-launcher ''${makeWrapperArgs[@]}
  '';

  passthru.updateScript = nix-update-script { };

  meta = {
    description = "Simple and lightweight app for running Windows games using UMU-Launcher";
    homepage = "https://github.com/Faugus/faugus-launcher";
    changelog = "https://github.com/Faugus/faugus-launcher/releases/tag/${finalAttrs.src.tag}";
    license = lib.licenses.mit;
    maintainers = [ ];
    mainProgram = "faugus-launcher";
    platforms = lib.platforms.linux;
  };
})
