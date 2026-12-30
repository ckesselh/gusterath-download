{
  lib,
  appimageTools,
  buildFHSEnv,
  fetchurl,
  makeDesktopItem,
  runCommand,
}:

# Guster-Rad: the released Linux build from this repo's releases, wrapped for NixOS. The game and the map data lie side by
# side in the store, so the first start loads nothing. The FHS environment of appimageTools brings Vulkan, Wayland/X11,
# PulseAudio/PipeWire and udev (gamepads). New versions come with this flake: from the store the game does not update itself.
let
  pname = "guster-rad";
  release = import ./release.nix;
  inherit (release) version tag;

  # A file lies in the release it is named after.
  from = name: lib.head (builtins.match "GusterRad-(v[0-9.]+-beta)-.*" name);

  files = lib.mapAttrs (
    name: hash:
    fetchurl {
      url = "https://github.com/ckesselh/gusterath-download/releases/download/${from name}/${name}";
      inherit hash;
    }
  ) release.hashes;
  game = files."GusterRad-${tag}-linux-x86_64.tar.gz";
  maps = lib.filterAttrs (name: _: lib.hasSuffix ".pck" name) files;

  # The archive as it is, and the map data beside it, where the game looks first.
  unpacked = runCommand "${pname}-unpacked-${version}" { preferLocalBuild = true; } ''
    mkdir $out
    tar -xzf ${game} -C $out --strip-components=1 --no-same-owner
    ${lib.concatStrings (lib.mapAttrsToList (name: file: "ln -s ${file} $out/${name}\n") maps)}
  '';

  desktopItem = makeDesktopItem {
    name = pname;
    desktopName = "Guster-Rad";
    genericName = "Open-World-Spiel";
    comment = "Ein Dorf am Abgrund";
    exec = pname;
    icon = pname;
    terminal = false;
    categories = [
      "Game"
      "ActionGame"
    ];
    keywords = [
      "Gusterath"
      "Guster"
      "Rad"
      "Dorf"
      "Trier"
      "Spiel"
    ];
    # Godot names the window after the project.
    startupWMClass = "Guster-Rad";
  };
in
buildFHSEnv (
  appimageTools.defaultFhsEnvArgs
  // {
    inherit pname version;
    runScript = "${unpacked}/GusterRad.x86_64";

    # As in Günther die Gurke 2: a libdecor plugin from the FHS environment can hang Godot on a Wayland compositor without
    # decorations of its own. The game runs fullscreen and needs none.
    profile = ''
      export LIBDECOR_PLUGIN_DIR=/var/empty

      # The gamepad that Sunshine makes for a stream, when it arrives after the start: without this RB is Start and LB is Back.
      export SDL_GAMECONTROLLERCONFIG="''${SDL_GAMECONTROLLERCONFIG:+$SDL_GAMECONTROLLERCONFIG
      }050017945e0400008e02000014010000,Sunshine Xbox 360,a:b0,b:b1,x:b3,y:b4,leftshoulder:b6,rightshoulder:b7,back:b10,start:b11,guide:b12,leftstick:b13,rightstick:b14,leftx:a0,lefty:a1,rightx:a3,righty:a4,lefttrigger:a2,righttrigger:a5,dpup:h0.1,dpright:h0.2,dpdown:h0.4,dpleft:h0.8,platform:Linux,"
    '';

    extraInstallCommands = ''
      install -Dm444 ${desktopItem}/share/applications/${pname}.desktop -t $out/share/applications
      install -Dm444 ${unpacked}/icon.png $out/share/icons/hicolor/512x512/apps/${pname}.png
      install -Dm444 ${unpacked}/LIZENZEN.txt -t $out/share/doc/${pname}
    '';

    passthru = { inherit unpacked; };

    meta = {
      description = "Guster-Rad, a German open-world game set in the village of Gusterath and in Trier";
      homepage = "https://guster-rad.vercel.app";
      license = lib.licenses.unfree;
      sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
      platforms = [ "x86_64-linux" ];
      mainProgram = pname;
    };
  }
)
